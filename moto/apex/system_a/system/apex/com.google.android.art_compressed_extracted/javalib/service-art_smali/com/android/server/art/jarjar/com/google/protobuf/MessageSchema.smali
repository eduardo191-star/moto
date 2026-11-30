.class final Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "MessageSchema.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Schema;


# static fields
.field private static final EMPTY_INT_ARRAY:[I

.field private static final UNSAFE:Lsun/misc/Unsafe;


# instance fields
.field private final buffer:[I

.field private final checkInitializedCount:I

.field private final defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

.field private final extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

.field private final hasExtensions:Z

.field private final intArray:[I

.field private final listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

.field private final lite:Z

.field private final mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

.field private final maxFieldNumber:I

.field private final minFieldNumber:I

.field private final newInstanceSchema:Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;

.field private final objects:[Ljava/lang/Object;

.field private final repeatedFieldOffsetStart:I

.field private final syntax:Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

.field private final unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

.field private final useCachedSizeField:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 73
    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 93
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;Z[IIILcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)V
    .registers 16

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    .line 197
    iput-object p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 198
    iput p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    .line 199
    iput p4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    .line 201
    instance-of p1, p5, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    iput-boolean p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->lite:Z

    .line 202
    iput-object p6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->syntax:Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

    if-eqz p14, :cond_1b

    .line 203
    invoke-virtual {p14, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->hasExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    iput-boolean p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    .line 204
    iput-boolean p7, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    .line 206
    iput-object p8, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    .line 207
    iput p9, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    .line 208
    iput p10, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    .line 210
    iput-object p11, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;

    .line 211
    iput-object p12, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 212
    iput-object p13, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 213
    iput-object p14, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    .line 214
    iput-object p5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    move-object p1, p15

    .line 215
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    return-void
.end method

.method private arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 4

    .line 4747
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p1

    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static booleanAt(Ljava/lang/Object;J)Z
    .registers 3

    .line 4722
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    return p0
.end method

.method private static checkMutable(Ljava/lang/Object;)V
    .registers 4

    .line 4700
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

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

.method private decodeMapEntry([BIILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 3510
    invoke-static {p1, p2, p6}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3511
    iget p1, p6, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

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
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static doubleAt(Ljava/lang/Object;J)D
    .registers 3

    .line 4706
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    return-wide p0
.end method

.method private equals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 9

    .line 824
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 825
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 827
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_1b2

    return v4

    .line 944
    :pswitch_12
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 946
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 945
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v4

    :cond_27
    return v3

    .line 925
    :pswitch_28
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 924
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 922
    :pswitch_35
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 921
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 885
    :pswitch_42
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_57

    .line 887
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 886
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_57

    return v4

    :cond_57
    return v3

    .line 882
    :pswitch_58
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 883
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_6b

    return v4

    :cond_6b
    return v3

    .line 879
    :pswitch_6c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_7d

    .line 880
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_7d

    return v4

    :cond_7d
    return v3

    .line 876
    :pswitch_7e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_91

    .line 877
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_91

    return v4

    :cond_91
    return v3

    .line 873
    :pswitch_92
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_a3

    .line 874
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_a3

    return v4

    :cond_a3
    return v3

    .line 870
    :pswitch_a4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_b5

    .line 871
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_b5

    return v4

    :cond_b5
    return v3

    .line 867
    :pswitch_b6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_c7

    .line 868
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_c7

    return v4

    :cond_c7
    return v3

    .line 863
    :pswitch_c8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_dd

    .line 865
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 864
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_dd

    return v4

    :cond_dd
    return v3

    .line 859
    :pswitch_de
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_f3

    .line 861
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 860
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f3

    return v4

    :cond_f3
    return v3

    .line 855
    :pswitch_f4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_109

    .line 857
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 856
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_109

    return v4

    :cond_109
    return v3

    .line 852
    :pswitch_10a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_11b

    .line 853
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p1

    if-ne p0, p1, :cond_11b

    return v4

    :cond_11b
    return v3

    .line 849
    :pswitch_11c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_12d

    .line 850
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_12d

    return v4

    :cond_12d
    return v3

    .line 846
    :pswitch_12e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_141

    .line 847
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_141

    return v4

    :cond_141
    return v3

    .line 843
    :pswitch_142
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_153

    .line 844
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_153

    return v4

    :cond_153
    return v3

    .line 840
    :pswitch_154
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_167

    .line 841
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_167

    return v4

    :cond_167
    return v3

    .line 837
    :pswitch_168
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_17b

    .line 838
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_17b

    return v4

    :cond_17b
    return v3

    .line 833
    :pswitch_17c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_195

    .line 834
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    .line 835
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    if-ne p0, p1, :cond_195

    return v4

    :cond_195
    return v3

    .line 829
    :pswitch_196
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_1b1

    .line 830
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    .line 831
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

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

.method private filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 4423
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    .line 4424
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p4

    invoke-static {p4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide p4

    .line 4425
    invoke-static {p1, p4, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_12

    return-object p3

    .line 4429
    :cond_12
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    return-object p3
.end method

.method private static floatAt(Ljava/lang/Object;J)F
    .registers 3

    .line 4710
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    return p0
.end method

.method private getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;
    .registers 2

    .line 3925
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 2

    .line 3921
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    aget-object p0, p0, p1

    return-object p0
.end method

.method private getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;
    .registers 5

    .line 3910
    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    .line 3911
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aget-object v0, v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    if-eqz v0, :cond_d

    return-object v0

    .line 3915
    :cond_d
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->getInstance()Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    add-int/lit8 v2, p1, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 3916
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aput-object v0, p0, p1

    return-object v0
.end method

.method static getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 3425
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 3426
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_10

    .line 3427
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 3428
    iput-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    :cond_10
    return-object v0
.end method

.method private getUnknownFieldsSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .registers 3

    .line 2061
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2062
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private static intAt(Ljava/lang/Object;J)I
    .registers 3

    .line 4714
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    return p0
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
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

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
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    .line 4764
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4765
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result p0

    const-wide/16 v2, 0x0

    packed-switch p0, :pswitch_data_f4

    .line 4810
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4808
    :pswitch_29
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_30

    return v5

    :cond_30
    return v4

    .line 4806
    :pswitch_31
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_3a

    return v5

    :cond_3a
    return v4

    .line 4804
    :pswitch_3b
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_42

    return v5

    :cond_42
    return v4

    .line 4802
    :pswitch_43
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_4c

    return v5

    :cond_4c
    return v4

    .line 4800
    :pswitch_4d
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_54

    return v5

    :cond_54
    return v4

    .line 4798
    :pswitch_55
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_5c

    return v5

    :cond_5c
    return v4

    .line 4796
    :pswitch_5d
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_64

    return v5

    :cond_64
    return v4

    .line 4794
    :pswitch_65
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_6f
    xor-int/2addr p0, v5

    return p0

    .line 4792
    :pswitch_71
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_78

    return v5

    :cond_78
    return v4

    .line 4783
    :pswitch_79
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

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
    instance-of p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz p1, :cond_93

    .line 4787
    sget-object p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_6f

    .line 4789
    :cond_93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4781
    :pswitch_99
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    return p0

    .line 4779
    :pswitch_9e
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_a5

    return v5

    :cond_a5
    return v4

    .line 4777
    :pswitch_a6
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_af

    return v5

    :cond_af
    return v4

    .line 4775
    :pswitch_b0
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_b7

    return v5

    :cond_b7
    return v4

    .line 4773
    :pswitch_b8
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_c1

    return v5

    :cond_c1
    return v4

    .line 4771
    :pswitch_c2
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_cb

    return v5

    :cond_cb
    return v4

    .line 4769
    :pswitch_cc
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    if-eqz p0, :cond_d7

    return v5

    :cond_d7
    return v4

    .line 4767
    :pswitch_d8
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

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
    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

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

.method private static isInitialized(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Schema;)Z
    .registers 5

    .line 4552
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4553
    invoke-interface {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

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
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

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
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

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
    invoke-interface {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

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
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 4575
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p0, 0x1

    return p0

    .line 4578
    :cond_16
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p1

    .line 4579
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;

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
    instance-of v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_f

    .line 4691
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method private isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 6

    .line 4837
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4838
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    .line 4839
    invoke-static {p2, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4833
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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

.method private static longAt(Ljava/lang/Object;J)J
    .registers 3

    .line 4718
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    return-wide p0
.end method

.method private mergeFromHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v4, p5

    const/4 v8, 0x0

    move-object v5, v8

    .line 2973
    :goto_6
    :try_start_6
    invoke-interface/range {p4 .. p4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v2

    .line 2974
    invoke-direct {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v3
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_756

    const/4 v0, 0x0

    if-gez v3, :cond_d5

    const v3, 0x7fffffff

    if-ne v2, v3, :cond_3d

    .line 3410
    iget v0, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    :goto_19
    iget v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v2, :cond_32

    .line 3411
    iget-object v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v2, v0

    move-object/from16 v6, p3

    move-object/from16 v5, p1

    move-object/from16 v2, p3

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v1

    move-object v1, v2

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    move-object v1, v9

    goto :goto_19

    :cond_32
    move-object/from16 v6, p1

    move-object/from16 v1, p3

    if-eqz v4, :cond_752

    .line 3416
    invoke-virtual {v6, v1, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_752

    :cond_3d
    move-object/from16 v6, p1

    move-object v9, v1

    move-object/from16 v1, p3

    .line 2981
    :try_start_42
    iget-boolean v3, v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-nez v3, :cond_4a

    move-object/from16 v7, p2

    move-object v3, v8

    goto :goto_53

    .line 2983
    :cond_4a
    iget-object v3, v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    move-object/from16 v7, p2

    invoke-virtual {v7, v4, v3, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->findExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Ljava/lang/Object;

    move-result-object v2
    :try_end_52
    .catchall {:try_start_42 .. :try_end_52} :catchall_cd

    move-object v3, v2

    :goto_53
    if-eqz v3, :cond_78

    move-object v6, v5

    .line 2987
    :try_start_56
    invoke-virtual/range {p2 .. p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v5
    :try_end_5a
    .catchall {:try_start_56 .. :try_end_5a} :catchall_6f

    move-object/from16 v2, p4

    move-object v0, v7

    move-object/from16 v7, p1

    .line 2990
    :try_start_5f
    invoke-virtual/range {v0 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->parseExtension(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v5
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_6a

    move-object v6, v7

    move-object v7, v4

    move-object v4, v2

    move-object v2, v1

    :goto_67
    move-object v4, v7

    move-object v1, v9

    goto :goto_6

    :catchall_6a
    move-exception v0

    move-object v2, v1

    move-object v10, v6

    move-object v6, v7

    goto :goto_74

    :catchall_6f
    move-exception v0

    move-object v2, v1

    move-object v10, v6

    move-object/from16 v6, p1

    :goto_74
    move-object v1, v9

    :goto_75
    move-object v5, v10

    goto/16 :goto_75c

    :cond_78
    move-object v2, v1

    move-object v7, v4

    move-object v10, v5

    move-object/from16 v4, p4

    .line 3000
    :try_start_7d
    invoke-virtual {v6, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;)Z

    move-result v1
    :try_end_81
    .catchall {:try_start_7d .. :try_end_81} :catchall_c9

    if-eqz v1, :cond_92

    .line 3001
    :try_start_83
    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->skipField()Z

    move-result v0

    if-eqz v0, :cond_8e

    move-object v4, v7

    move-object v1, v9

    move-object v5, v10

    goto/16 :goto_6

    :cond_8e
    move-object v5, v10

    goto :goto_a2

    :catchall_90
    move-exception v0

    goto :goto_74

    :cond_92
    if-nez v10, :cond_9a

    .line 3006
    invoke-virtual {v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_98
    .catchall {:try_start_83 .. :try_end_98} :catchall_90

    move-object v5, v1

    goto :goto_9b

    :cond_9a
    move-object v5, v10

    .line 3009
    :goto_9b
    :try_start_9b
    invoke-virtual {v6, v5, v4, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_9f
    .catchall {:try_start_9b .. :try_end_9f} :catchall_c4

    if-eqz v0, :cond_a2

    goto :goto_67

    .line 3410
    :cond_a2
    :goto_a2
    iget v0, v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    :goto_a5
    iget v1, v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v1, :cond_bc

    .line 3411
    iget-object v1, v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v1, v0

    move-object/from16 v6, p3

    move-object/from16 v5, p1

    move-object v1, v9

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v2

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    move-object v9, v1

    goto :goto_a5

    :cond_bc
    move-object v9, v2

    if-eqz v4, :cond_752

    .line 3416
    invoke-virtual {v6, v9, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_752

    :catchall_c4
    move-exception v0

    move-object v1, v9

    move-object v9, v2

    goto/16 :goto_75c

    :catchall_c9
    move-exception v0

    move-object v1, v9

    move-object v9, v2

    goto :goto_75

    :catchall_cd
    move-exception v0

    move-object v10, v9

    move-object v9, v1

    move-object v1, v10

    move-object v10, v5

    move-object v2, v9

    goto/16 :goto_75c

    :cond_d5
    move-object/from16 v6, p1

    move-object/from16 v9, p3

    move-object v7, v4

    move-object v10, v5

    move-object/from16 v4, p4

    .line 3017
    :try_start_dd
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5
    :try_end_e1
    .catchall {:try_start_dd .. :try_end_e1} :catchall_ef

    .line 3020
    :try_start_e1
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v11
    :try_end_e5
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_e1 .. :try_end_e5} :catch_6f6
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_6f1

    packed-switch v11, :pswitch_data_77c

    if-nez v10, :cond_f7

    .line 3383
    :try_start_ea
    invoke-virtual {v6, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_ee
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_ea .. :try_end_ee} :catch_f2
    .catchall {:try_start_ea .. :try_end_ee} :catchall_ef

    goto :goto_f8

    :catchall_ef
    move-exception v0

    move-object v2, v9

    goto :goto_75

    :catch_f2
    move-object v2, v9

    move-object v5, v10

    move-object v9, v6

    goto/16 :goto_6fa

    :cond_f7
    move-object v5, v10

    .line 3385
    :goto_f8
    :try_start_f8
    invoke-virtual {v6, v5, v4, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_fc
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_f8 .. :try_end_fc} :catch_132
    .catchall {:try_start_f8 .. :try_end_fc} :catchall_12a

    if-nez v0, :cond_124

    .line 3410
    iget v0, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    :goto_101
    iget v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v2, :cond_11a

    .line 3411
    iget-object v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v2, v0

    move-object/from16 v6, p3

    move-object/from16 v5, p1

    move-object v2, v9

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v2

    move-object v9, v5

    add-int/lit8 v0, v0, 0x1

    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    goto :goto_101

    :cond_11a
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    if-eqz v4, :cond_752

    .line 3416
    invoke-virtual {v9, v6, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_752

    :cond_124
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    move-object v2, v6

    goto/16 :goto_6ee

    :catchall_12a
    move-exception v0

    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    move-object v2, v6

    :goto_12f
    move-object v6, v9

    goto/16 :goto_75c

    :catch_132
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    move-object v2, v6

    goto/16 :goto_6fa

    :pswitch_138
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3374
    :try_start_13b
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 3376
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v11

    .line 3375
    invoke-interface {v4, v5, v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3377
    invoke-direct {v1, v6, v2, v3, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    :goto_14b
    move-object v2, v6

    goto/16 :goto_6ed

    :catchall_14e
    move-exception v0

    move-object v2, v6

    :goto_150
    move-object v6, v9

    goto/16 :goto_75

    :catch_153
    move-object v2, v6

    :catch_154
    :goto_154
    move-object v5, v10

    goto/16 :goto_6fa

    :pswitch_157
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3368
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt64()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3367
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3369
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_14b

    :pswitch_16d
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3363
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt32()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 3362
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3364
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_14b

    :pswitch_183
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3358
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3357
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3359
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_14b

    :pswitch_199
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3353
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed32()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 3352
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3354
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_14b

    :pswitch_1af
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3339
    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readEnum()I

    move-result v11

    .line 3340
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 3342
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v12

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v6, v12, v13, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3343
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_14b

    :pswitch_1c8
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3334
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt32()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 3333
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3335
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_1df
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3329
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object v5

    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3330
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_1f2
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3322
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 3324
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v11

    .line 3323
    invoke-interface {v4, v5, v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3325
    invoke-direct {v1, v6, v2, v3, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_14b

    :pswitch_207
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3316
    invoke-direct {v1, v6, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;)V

    .line 3317
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_212
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3312
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBool()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 3311
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3313
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_229
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3307
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed32()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 3306
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3308
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_240
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3302
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3301
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3303
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_257
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3297
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt32()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 3296
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3298
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_26e
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3292
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt64()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3291
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3293
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_285
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3287
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt64()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 3286
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3288
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_29c
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3282
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFloat()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    .line 3281
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3283
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_14b

    :pswitch_2b3
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3277
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readDouble()D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    .line 3276
    invoke-static {v6, v11, v12, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3278
    invoke-direct {v1, v6, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V
    :try_end_2c8
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_13b .. :try_end_2c8} :catch_153
    .catchall {:try_start_13b .. :try_end_2c8} :catchall_14e

    goto/16 :goto_14b

    :pswitch_2ca
    move-object v15, v9

    move-object v9, v6

    move-object v6, v15

    .line 3273
    :try_start_2cd
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v4

    move-object v2, v6

    move-object v5, v7

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;)V
    :try_end_2d8
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2cd .. :try_end_2d8} :catch_2e5
    .catchall {:try_start_2cd .. :try_end_2d8} :catchall_2e0

    move-object/from16 v2, p3

    move-object/from16 v4, p4

    :goto_2dc
    move-object/from16 v7, p5

    goto/16 :goto_6ed

    :catchall_2e0
    move-exception v0

    move-object/from16 v2, p3

    goto/16 :goto_150

    :catch_2e5
    move-object/from16 v2, p3

    move-object/from16 v4, p4

    :goto_2e9
    move-object/from16 v7, p5

    goto/16 :goto_154

    :pswitch_2ed
    move-object v9, v6

    .line 3266
    :try_start_2ee
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v4

    .line 3268
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6
    :try_end_2f6
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2ee .. :try_end_2f6} :catch_2e5
    .catchall {:try_start_2ee .. :try_end_2f6} :catchall_312

    move-object/from16 v2, p3

    move-object/from16 v7, p5

    move-wide v3, v4

    move-object/from16 v5, p4

    .line 3264
    :try_start_2fd
    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->readGroupList(Ljava/lang/Object;JLcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_300
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2fd .. :try_end_300} :catch_30d
    .catchall {:try_start_2fd .. :try_end_300} :catchall_307

    move-object v7, v1

    move-object v1, v2

    move-object v11, v5

    :goto_303
    move-object v2, v1

    :goto_304
    move-object v1, v7

    move-object v4, v11

    goto :goto_2dc

    :catchall_307
    move-exception v0

    move-object v7, v1

    move-object v1, v2

    :goto_30a
    move-object v1, v7

    goto/16 :goto_150

    :catch_30d
    move-object/from16 v7, p5

    move-object v4, v5

    goto/16 :goto_154

    :catchall_312
    move-exception v0

    move-object v7, v1

    move-object/from16 v1, p3

    :goto_316
    move-object v2, v1

    goto :goto_30a

    :pswitch_318
    move-object v7, v1

    move-object v11, v4

    move-object v1, v9

    move-object v9, v6

    .line 3259
    :try_start_31c
    iget-object v2, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3260
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 3259
    invoke-interface {v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    goto :goto_303

    :catchall_32a
    move-exception v0

    goto :goto_316

    :catch_32c
    move-object v2, v1

    :catch_32d
    :goto_32d
    move-object v1, v7

    move-object v5, v10

    :goto_32f
    move-object v4, v11

    move-object/from16 v7, p5

    goto/16 :goto_6fa

    :pswitch_334
    move-object v7, v1

    move-object v11, v4

    move-object v1, v9

    move-object v9, v6

    .line 3255
    iget-object v2, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3256
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 3255
    invoke-interface {v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    goto :goto_303

    :pswitch_346
    move-object v7, v1

    move-object v11, v4

    move-object v1, v9

    move-object v9, v6

    .line 3251
    iget-object v2, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3252
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 3251
    invoke-interface {v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    goto :goto_303

    :pswitch_358
    move-object v7, v1

    move-object v11, v4

    move-object v1, v9

    move-object v9, v6

    .line 3247
    iget-object v2, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3248
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 3247
    invoke-interface {v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_369
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_31c .. :try_end_369} :catch_32c
    .catchall {:try_start_31c .. :try_end_369} :catchall_32a

    goto :goto_303

    :pswitch_36a
    move-object v7, v1

    move-object v11, v4

    move-object v1, v9

    move-object v9, v6

    .line 3233
    :try_start_36e
    iget-object v4, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3234
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v4, v1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v4

    .line 3235
    invoke-interface {v11, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3241
    invoke-direct {v7, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;
    :try_end_37e
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_36e .. :try_end_37e} :catch_3a2
    .catchall {:try_start_36e .. :try_end_37e} :catchall_39d

    move-object v3, v4

    const/4 v4, 0x0

    move-object v6, v9

    move-object v5, v10

    .line 3237
    :try_start_382
    invoke-static/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v5
    :try_end_386
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_382 .. :try_end_386} :catch_397
    .catchall {:try_start_382 .. :try_end_386} :catchall_38f

    move-object v2, v1

    move-object/from16 v9, p1

    :goto_389
    move-object v1, v7

    move-object v4, v11

    move-object/from16 v7, p5

    goto/16 :goto_6ee

    :catchall_38f
    move-exception v0

    move-object v2, v1

    move-object v6, v5

    :goto_392
    move-object v1, v7

    move-object/from16 v6, p1

    goto/16 :goto_75c

    :catch_397
    move-object v6, v5

    move-object/from16 v9, p1

    :goto_39a
    move-object v2, v1

    :goto_39b
    move-object v1, v7

    goto :goto_32f

    :catchall_39d
    move-exception v0

    move-object v2, v1

    move-object v6, v10

    :goto_3a0
    move-object v5, v6

    goto :goto_392

    :catch_3a2
    move-object v6, v10

    move-object/from16 v9, p1

    move-object v2, v1

    :goto_3a6
    move-object v5, v6

    goto :goto_39b

    :pswitch_3a8
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3228
    :try_start_3ac
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3229
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3228
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    :goto_3b9
    move-object/from16 v9, p1

    move-object v10, v6

    goto/16 :goto_304

    :catchall_3be
    move-exception v0

    goto :goto_3a0

    :catch_3c0
    move-object/from16 v9, p1

    goto :goto_3a6

    :pswitch_3c3
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3224
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3225
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3224
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_3d5
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3220
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3221
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3220
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_3e7
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3216
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3217
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3216
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_3f9
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3212
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3213
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3212
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_40b
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3208
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3209
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3208
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_41d
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3204
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3205
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3204
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    goto :goto_3b9

    :pswitch_42f
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3200
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3201
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3200
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    goto/16 :goto_3b9

    :pswitch_442
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3196
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3197
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3196
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    goto/16 :goto_3b9

    :pswitch_455
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3192
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3193
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3192
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    goto/16 :goto_3b9

    :pswitch_468
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3188
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3189
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3188
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    goto/16 :goto_3b9

    :pswitch_47b
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3184
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3185
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3184
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    goto/16 :goto_3b9

    :pswitch_48e
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3180
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3181
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3180
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_49f
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3ac .. :try_end_49f} :catch_3c0
    .catchall {:try_start_3ac .. :try_end_49f} :catchall_3be

    goto/16 :goto_3b9

    :pswitch_4a1
    move-object v7, v1

    move v1, v2

    move-object v11, v4

    move-object v2, v9

    move-object v6, v10

    .line 3166
    :try_start_4a6
    iget-object v4, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3167
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v9

    invoke-virtual {v4, v2, v9, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v4

    .line 3168
    invoke-interface {v11, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3174
    invoke-direct {v7, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;
    :try_end_4b6
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4a6 .. :try_end_4b6} :catch_4d7
    .catchall {:try_start_4a6 .. :try_end_4b6} :catchall_4d1

    move-object v3, v4

    const/4 v4, 0x0

    move-object v5, v2

    move v2, v1

    move-object v1, v5

    move-object v5, v6

    move-object/from16 v6, p1

    .line 3170
    :try_start_4be
    invoke-static/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v5
    :try_end_4c2
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4be .. :try_end_4c2} :catch_4cd
    .catchall {:try_start_4be .. :try_end_4c2} :catchall_4c6

    move-object v2, v1

    move-object v9, v6

    goto/16 :goto_389

    :catchall_4c6
    move-exception v0

    move-object v2, v1

    move-object v10, v5

    move-object v9, v6

    move-object v1, v7

    goto/16 :goto_75c

    :catch_4cd
    move-object v10, v5

    move-object v9, v6

    goto/16 :goto_39a

    :catchall_4d1
    move-exception v0

    move-object/from16 v9, p1

    move-object v10, v6

    goto/16 :goto_30a

    :catch_4d7
    move-object/from16 v9, p1

    move-object v10, v6

    goto/16 :goto_32d

    :pswitch_4dc
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v9, v6

    .line 3161
    :try_start_4e0
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3162
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3161
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    goto/16 :goto_304

    :catchall_4ef
    move-exception v0

    goto/16 :goto_30a

    :pswitch_4f2
    move-object v7, v1

    move-object v11, v4

    move-object v2, v9

    move-object v9, v6

    .line 3157
    iget-object v1, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3158
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 3157
    invoke-interface {v11, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBytesList(Ljava/util/List;)V
    :try_end_503
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4e0 .. :try_end_503} :catch_32d
    .catchall {:try_start_4e0 .. :try_end_503} :catchall_4ef

    goto/16 :goto_304

    :pswitch_505
    move-object v7, v1

    move-object v11, v4

    move v1, v5

    move-object v2, v9

    move-object v9, v6

    .line 3152
    :try_start_50a
    invoke-direct {v7, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v5
    :try_end_50e
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_50a .. :try_end_50e} :catch_51e
    .catchall {:try_start_50a .. :try_end_50e} :catchall_4ef

    move-object/from16 v6, p5

    move v3, v1

    move-object v1, v7

    .line 3148
    :try_start_512
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->readMessageList(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_515
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_512 .. :try_end_515} :catch_51b
    .catchall {:try_start_512 .. :try_end_515} :catchall_518

    move-object v7, v6

    goto/16 :goto_6ed

    :catchall_518
    move-exception v0

    goto/16 :goto_150

    :catch_51b
    move-object v7, v6

    goto/16 :goto_154

    :catch_51e
    move-object v1, v7

    move-object v4, v11

    goto/16 :goto_2e9

    :pswitch_522
    move-object v2, v9

    move-object v9, v6

    .line 3144
    :try_start_524
    invoke-direct {v1, v2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->readStringList(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;)V

    goto/16 :goto_6ed

    :pswitch_529
    move-object v2, v9

    move-object v9, v6

    .line 3140
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3141
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3140
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_53a
    move-object v2, v9

    move-object v9, v6

    .line 3136
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3137
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3136
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_54b
    move-object v2, v9

    move-object v9, v6

    .line 3132
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3133
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3132
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_55c
    move-object v2, v9

    move-object v9, v6

    .line 3128
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3129
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3128
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_56d
    move-object v2, v9

    move-object v9, v6

    .line 3124
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3125
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3124
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_57e
    move-object v2, v9

    move-object v9, v6

    .line 3120
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3121
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3120
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_58f
    move-object v2, v9

    move-object v9, v6

    .line 3116
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3117
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3116
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_5a0
    move-object v2, v9

    move-object v9, v6

    .line 3112
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 3113
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3112
    invoke-interface {v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    goto/16 :goto_6ed

    :pswitch_5b1
    move-object v2, v9

    move-object v9, v6

    .line 3105
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 3107
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 3106
    invoke-interface {v4, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3108
    invoke-direct {v1, v2, v3, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_6ed

    :pswitch_5c5
    move-object v2, v9

    move-object v9, v6

    .line 3100
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt64()J

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3101
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_5d7
    move-object v2, v9

    move-object v9, v6

    .line 3096
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSInt32()I

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3097
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_5e9
    move-object v2, v9

    move-object v9, v6

    .line 3092
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3093
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_5fb
    move-object v2, v9

    move-object v9, v6

    .line 3088
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readSFixed32()I

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3089
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_60d
    move-object v2, v9

    move-object v9, v6

    .line 3075
    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readEnum()I

    move-result v6

    .line 3076
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 3078
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v11

    invoke-static {v2, v11, v12, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3079
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_622
    move-object v2, v9

    move-object v9, v6

    .line 3070
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt32()I

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3071
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_634
    move-object v2, v9

    move-object v9, v6

    .line 3066
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3067
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_646
    move-object v2, v9

    move-object v9, v6

    .line 3059
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 3061
    invoke-direct {v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 3060
    invoke-interface {v4, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3062
    invoke-direct {v1, v2, v3, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_6ed

    :pswitch_65a
    move-object v2, v9

    move-object v9, v6

    .line 3054
    invoke-direct {v1, v2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;)V

    .line 3055
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_664
    move-object v2, v9

    move-object v9, v6

    .line 3050
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBool()Z

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 3051
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_676
    move-object v2, v9

    move-object v9, v6

    .line 3046
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed32()I

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3047
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_6ed

    :pswitch_688
    move-object v2, v9

    move-object v9, v6

    .line 3042
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3043
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_6ed

    :pswitch_699
    move-object v2, v9

    move-object v9, v6

    .line 3038
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt32()I

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3039
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_6ed

    :pswitch_6aa
    move-object v2, v9

    move-object v9, v6

    .line 3034
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt64()J

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3035
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_6ed

    :pswitch_6bb
    move-object v2, v9

    move-object v9, v6

    .line 3030
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readInt64()J

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3031
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_6ed

    :pswitch_6cc
    move-object v2, v9

    move-object v9, v6

    .line 3026
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readFloat()F

    move-result v11

    invoke-static {v2, v5, v6, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 3027
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_6ed

    :pswitch_6dd
    move-object v2, v9

    move-object v9, v6

    .line 3022
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readDouble()D

    move-result-wide v11

    invoke-static {v2, v5, v6, v11, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 3023
    invoke-direct {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V
    :try_end_6ed
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_524 .. :try_end_6ed} :catch_154
    .catchall {:try_start_524 .. :try_end_6ed} :catchall_518

    :goto_6ed
    move-object v5, v10

    :cond_6ee
    :goto_6ee
    move-object v6, v9

    goto/16 :goto_753

    :catchall_6f1
    move-exception v0

    move-object v2, v9

    move-object v9, v6

    goto/16 :goto_75

    :catch_6f6
    move-object v2, v9

    move-object v9, v6

    goto/16 :goto_154

    .line 3394
    :goto_6fa
    :try_start_6fa
    invoke-virtual {v9, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;)Z

    move-result v3

    if-eqz v3, :cond_727

    .line 3395
    invoke-interface {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->skipField()Z

    move-result v0
    :try_end_704
    .catchall {:try_start_6fa .. :try_end_704} :catchall_724

    if-nez v0, :cond_6ee

    .line 3410
    iget v0, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    :goto_709
    iget v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v3, :cond_71d

    .line 3411
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v0

    move-object/from16 v6, p3

    move-object v5, v9

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    move-object v9, v6

    goto :goto_709

    :cond_71d
    move-object v6, v9

    if-eqz v4, :cond_752

    .line 3416
    :goto_720
    invoke-virtual {v6, v2, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_752

    :catchall_724
    move-exception v0

    goto/16 :goto_12f

    :cond_727
    move-object v6, v9

    if-nez v5, :cond_732

    .line 3400
    :try_start_72a
    invoke-virtual {v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    goto :goto_732

    :catchall_730
    move-exception v0

    goto :goto_75c

    .line 3402
    :cond_732
    :goto_732
    invoke-virtual {v6, v5, v4, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_736
    .catchall {:try_start_72a .. :try_end_736} :catchall_730

    if-nez v0, :cond_753

    .line 3410
    iget v0, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    :goto_73b
    iget v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v3, :cond_74f

    .line 3411
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v0

    move-object/from16 v6, p3

    move-object/from16 v5, p1

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_73b

    :cond_74f
    if-eqz v4, :cond_752

    goto :goto_720

    :cond_752
    :goto_752
    return-void

    :cond_753
    :goto_753
    move-object v4, v7

    goto/16 :goto_6

    :catchall_756
    move-exception v0

    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object v10, v5

    .line 3410
    :goto_75c
    iget v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v7, v3

    move-object v4, v5

    :goto_760
    iget v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v7, v3, :cond_776

    .line 3411
    iget-object v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v7

    move-object/from16 v6, p3

    move-object/from16 v5, p1

    .line 3412
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    goto :goto_760

    :cond_776
    if-eqz v4, :cond_77b

    .line 3416
    invoke-virtual {v6, v2, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3418
    :cond_77b
    throw v0

    :pswitch_data_77c
    .packed-switch 0x0
        :pswitch_6dd
        :pswitch_6cc
        :pswitch_6bb
        :pswitch_6aa
        :pswitch_699
        :pswitch_688
        :pswitch_676
        :pswitch_664
        :pswitch_65a
        :pswitch_646
        :pswitch_634
        :pswitch_622
        :pswitch_60d
        :pswitch_5fb
        :pswitch_5e9
        :pswitch_5d7
        :pswitch_5c5
        :pswitch_5b1
        :pswitch_5a0
        :pswitch_58f
        :pswitch_57e
        :pswitch_56d
        :pswitch_55c
        :pswitch_54b
        :pswitch_53a
        :pswitch_529
        :pswitch_522
        :pswitch_505
        :pswitch_4f2
        :pswitch_4dc
        :pswitch_4a1
        :pswitch_48e
        :pswitch_47b
        :pswitch_468
        :pswitch_455
        :pswitch_442
        :pswitch_42f
        :pswitch_41d
        :pswitch_40b
        :pswitch_3f9
        :pswitch_3e7
        :pswitch_3d5
        :pswitch_3c3
        :pswitch_3a8
        :pswitch_36a
        :pswitch_358
        :pswitch_346
        :pswitch_334
        :pswitch_318
        :pswitch_2ed
        :pswitch_2ca
        :pswitch_2b3
        :pswitch_29c
        :pswitch_285
        :pswitch_26e
        :pswitch_257
        :pswitch_240
        :pswitch_229
        :pswitch_212
        :pswitch_207
        :pswitch_1f2
        :pswitch_1df
        :pswitch_1c8
        :pswitch_1af
        :pswitch_199
        :pswitch_183
        :pswitch_16d
        :pswitch_157
        :pswitch_138
    .end packed-switch
.end method

.method private final mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;)V
    .registers 10

    .line 4396
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p2

    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4397
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_18

    .line 4403
    iget-object p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 4404
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_2f

    .line 4405
    :cond_18
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 4407
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4408
    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4409
    invoke-static {p1, v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p2, v2

    .line 4411
    :cond_2f
    :goto_2f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 4412
    invoke-interface {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 4413
    invoke-interface {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    const/4 p0, 0x0

    .line 4411
    invoke-interface {p5, p1, p0, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readMap(Ljava/util/Map;Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method private mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 1385
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1389
    :cond_7
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1390
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 1392
    sget-object v2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_52

    .line 1398
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p2

    .line 1399
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_39

    .line 1400
    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    .line 1402
    invoke-virtual {v2, p1, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_35

    .line 1405
    :cond_2b
    invoke-interface {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 1406
    invoke-interface {p2, v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1407
    invoke-virtual {v2, p1, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1409
    :goto_35
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1414
    :cond_39
    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1415
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4e

    .line 1416
    invoke-interface {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1417
    invoke-interface {p2, p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1418
    invoke-virtual {v2, p1, v0, v1, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1421
    :cond_4e
    invoke-interface {p2, p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1394
    :cond_52
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Source subfield "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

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
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v0

    .line 1426
    invoke-direct {p0, p2, v0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 1430
    :cond_b
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1431
    sget-object v3, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_56

    .line 1437
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p2

    .line 1438
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 1439
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 1441
    invoke-virtual {v3, p1, v1, v2, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_39

    .line 1444
    :cond_2f
    invoke-interface {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1445
    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1446
    invoke-virtual {v3, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1448
    :goto_39
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1453
    :cond_3d
    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1454
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_52

    .line 1455
    invoke-interface {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1456
    invoke-interface {p2, p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1457
    invoke-virtual {v3, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1460
    :cond_52
    invoke-interface {p2, p0, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1433
    :cond_56
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Source subfield "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1434
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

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
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1203
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1204
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 1206
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v0

    packed-switch v0, :pswitch_data_164

    goto/16 :goto_162

    .line 1377
    :pswitch_15
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1371
    :pswitch_19
    invoke-direct {p0, p2, v3, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1372
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1373
    invoke-direct {p0, p1, v3, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1362
    :pswitch_2a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1355
    :pswitch_2e
    invoke-direct {p0, p2, v3, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1356
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1357
    invoke-direct {p0, p1, v3, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1344
    :pswitch_3f
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-static {p0, p1, p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->mergeMap(Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1341
    :pswitch_45
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1307
    :pswitch_4b
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1301
    :pswitch_4f
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1302
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1303
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1295
    :pswitch_60
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1296
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1297
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1289
    :pswitch_71
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1290
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1291
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1283
    :pswitch_82
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1284
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1285
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1277
    :pswitch_93
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1278
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1279
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1271
    :pswitch_a4
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1272
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1273
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1265
    :pswitch_b5
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1266
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1267
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1262
    :pswitch_c6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1256
    :pswitch_ca
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1257
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1258
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1250
    :pswitch_db
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1251
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 1252
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1244
    :pswitch_ec
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1245
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1246
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1238
    :pswitch_fd
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1239
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1240
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1232
    :pswitch_10e
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1233
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1234
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1226
    :pswitch_11f
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1227
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1228
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1220
    :pswitch_130
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1221
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1222
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1214
    :pswitch_141
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1215
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 1216
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1208
    :pswitch_152
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1209
    invoke-static {p2, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 1210
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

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
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 4247
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 4250
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    if-nez p0, :cond_17

    .line 4251
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4255
    :cond_17
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p0, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4256
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4261
    :cond_24
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4263
    invoke-interface {v0, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method private mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 7

    .line 4274
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 4277
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p2

    if-nez p2, :cond_f

    .line 4278
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4282
    :cond_f
    sget-object p2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4283
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4288
    :cond_24
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4290
    invoke-interface {v0, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method static newSchema(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/MessageInfo;Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;
    .registers 7

    .line 226
    instance-of p0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;

    if-eqz p0, :cond_b

    .line 227
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;

    invoke-static/range {p1 .. p6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->newSchemaForRawMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    .line 236
    :cond_b
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-static/range {p1 .. p6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->newSchemaForMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/StructuralMessageInfo;Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0
.end method

.method static newSchemaForMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/StructuralMessageInfo;Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;
    .registers 6

    const/4 p0, 0x0

    .line 632
    throw p0
.end method

.method static newSchemaForRawMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;
    .registers 39

    .line 253
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getStringInfo()Ljava/lang/String;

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
    sget-object v6, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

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
    sget-object v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 404
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getObjects()[Ljava/lang/Object;

    move-result-object v13

    .line 406
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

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
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

    move-result-object v1

    sget-object v2, Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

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

    invoke-static {v14, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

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

    invoke-static {v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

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

    invoke-static {v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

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
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

    move-result-object v1

    move/from16 v27, v3

    sget-object v3, Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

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

    invoke-static {v14, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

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
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;

    .line 587
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    move-result-object v13

    .line 588
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/art/jarjar/com/google/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;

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

    invoke-direct/range {v8 .. v23}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/ProtoSyntax;Z[IIILcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;)V

    return-object v8
.end method

.method private numberAt(I)I
    .registers 2

    .line 4652
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static oneofDoubleAt(Ljava/lang/Object;J)D
    .registers 3

    .line 4726
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method private static oneofFloatAt(Ljava/lang/Object;J)F
    .registers 3

    .line 4730
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static oneofIntAt(Ljava/lang/Object;J)I
    .registers 3

    .line 4734
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static oneofLongAt(Ljava/lang/Object;J)J
    .registers 3

    .line 4738
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private parseMapField(Ljava/lang/Object;[BIIIJLcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13

    .line 3737
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3738
    invoke-direct {p0, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p5

    .line 3739
    invoke-virtual {v0, p1, p6, p7}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 3740
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 3742
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 3743
    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3744
    invoke-virtual {v0, p1, p6, p7, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v1, v2

    .line 3746
    :cond_21
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 3750
    invoke-interface {p1, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 3751
    invoke-interface {p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p7

    const/4 p6, 0x0

    move p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p0

    .line 3746
    invoke-direct/range {p2 .. p8}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->decodeMapEntry([BIILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method private parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p6

    move/from16 v2, p7

    move-wide/from16 v3, p10

    move/from16 v10, p12

    .line 3769
    sget-object v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3770
    iget-object v6, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v7, v10, 0x2

    aget v6, v6, v7

    const v7, 0xfffff

    and-int/2addr v6, v7

    int-to-long v6, v6

    const/4 v8, 0x5

    const/4 v11, 0x1

    const/4 v12, 0x2

    packed-switch p9, :pswitch_data_1b6

    :cond_1f
    move/from16 v0, p3

    goto/16 :goto_1b4

    :pswitch_23
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1f

    .line 3889
    invoke-direct {v0, v1, v9, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    and-int/lit8 v3, p5, -0x8

    or-int/lit8 v7, v3, 0x4

    .line 3894
    invoke-direct {v0, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v8, p13

    .line 3892
    invoke-static/range {v2 .. v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;[BIIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3900
    invoke-direct {v0, v1, v9, v10, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v3

    :pswitch_42
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_5f

    .line 3882
    invoke-static {v11, v8, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3883
    iget-wide v10, v13, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3884
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :cond_5f
    move v0, v8

    goto/16 :goto_1b4

    :pswitch_62
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_5f

    .line 3875
    invoke-static {v11, v8, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3876
    iget v2, v13, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3877
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_7f
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_5f

    .line 3861
    invoke-static {v11, v8, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3862
    iget v8, v13, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3863
    invoke-direct {v0, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 3865
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v1, v3, v4, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3866
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v2

    :pswitch_9b
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_5f

    .line 3854
    invoke-static {v11, v8, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3855
    iget-object v2, v13, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3856
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_b0
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_5f

    .line 3845
    invoke-direct {v0, v1, v9, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3848
    invoke-direct {v0, v10}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move/from16 v6, p4

    move v5, v8

    move-object v4, v11

    move-object v7, v13

    .line 3847
    invoke-static/range {v2 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;[BIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3849
    invoke-direct {v0, v1, v9, v10, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v3

    :pswitch_cd
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-ne v2, v12, :cond_1b4

    .line 3827
    invoke-static {v10, v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3828
    iget v2, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-nez v2, :cond_e3

    .line 3830
    const-string v2, ""

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_102

    :cond_e3
    const/high16 v8, 0x20000000

    and-int v8, p8, v8

    if-eqz v8, :cond_f7

    add-int v8, v0, v2

    .line 3833
    invoke-static {v10, v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v8

    if-eqz v8, :cond_f2

    goto :goto_f7

    .line 3834
    :cond_f2
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 3836
    :cond_f7
    :goto_f7
    new-instance v8, Ljava/lang/String;

    sget-object v11, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v10, v0, v2, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 3837
    invoke-virtual {v5, v1, v3, v4, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v0, v2

    .line 3840
    :goto_102
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_106
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3820
    invoke-static {v10, v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3821
    iget-wide v12, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v14, 0x0

    cmp-long v2, v12, v14

    if-eqz v2, :cond_11b

    goto :goto_11c

    :cond_11b
    const/4 v11, 0x0

    :goto_11c
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3822
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_127
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v8, :cond_1b4

    .line 3813
    invoke-static/range {p2 .. p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    .line 3815
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_13e
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v11, :cond_1b4

    .line 3805
    invoke-static/range {p2 .. p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    .line 3807
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_155
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3797
    invoke-static {v10, v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3798
    iget v2, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3799
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_16e
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3789
    invoke-static {v10, v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3790
    iget-wide v10, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3791
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_187
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v8, :cond_1b4

    .line 3781
    invoke-static/range {p2 .. p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    .line 3783
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_19e
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v11, :cond_1b4

    .line 3774
    invoke-static/range {p2 .. p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    .line 3776
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_1b4
    :goto_1b4
    return v0

    nop

    :pswitch_data_1b6
    .packed-switch 0x33
        :pswitch_19e
        :pswitch_187
        :pswitch_16e
        :pswitch_16e
        :pswitch_155
        :pswitch_13e
        :pswitch_127
        :pswitch_106
        :pswitch_cd
        :pswitch_b0
        :pswitch_9b
        :pswitch_155
        :pswitch_7f
        :pswitch_127
        :pswitch_13e
        :pswitch_62
        :pswitch_42
        :pswitch_23
    .end packed-switch
.end method

.method private parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 23

    move/from16 v1, p8

    move-wide/from16 v2, p12

    .line 3576
    sget-object v4, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 3577
    invoke-interface {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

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
    invoke-interface {v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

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
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3712
    invoke-static/range {p6 .. p12}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeGroupList(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_44
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_4d

    .line 3704
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedSInt64List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeSInt64List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_5e
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_67

    .line 3696
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedSInt32List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeSInt32List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_78
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_81

    .line 3679
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {v2 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3689
    :goto_8c
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    const/4 p3, 0x0

    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    const/4 p4, 0x0

    move-object/from16 p12, p0

    move-object p7, p1

    move-object/from16 p11, p3

    move-object/from16 p10, p4

    move/from16 p8, p6

    move-object/from16 p9, v6

    .line 3685
    invoke-static/range {p7 .. p12}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytesList(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_b3
    if-ne p7, v7, :cond_1ab

    .line 3662
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3661
    invoke-static/range {p6 .. p12}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringList(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringListRequireUtf8(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_f5
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_fe

    .line 3644
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedBoolList([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeBoolList(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_10f
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_118

    .line 3636
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFixed32List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_129
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_132

    .line 3626
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFixed64List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_143
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_14c

    .line 3616
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_15d
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_166

    .line 3606
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint64List([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64List(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_177
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_180

    .line 3596
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFloatList([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloatList(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_191
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_19a

    .line 3588
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedDoubleList([BILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    invoke-static/range {p6 .. p11}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeDoubleList(I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_e

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_e

    const/4 v0, 0x0

    .line 4849
    invoke-direct {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_e
    const/4 p0, -0x1

    return p0
.end method

.method private positionForFieldNumber(II)I
    .registers 4

    .line 4855
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_d

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_d

    .line 4856
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method private presenceMaskAndOffsetAt(I)I
    .registers 2

    .line 4660
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x2

    aget p0, p0, p1

    return p0
.end method

.method private readGroupList(Ljava/lang/Object;JLcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7

    .line 4647
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 4648
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p0

    .line 4647
    invoke-interface {p4, p0, p5, p6}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readGroupList(Ljava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method private readMessageList(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 4635
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4636
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 4637
    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p0

    .line 4636
    invoke-interface {p3, p0, p4, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readMessageList(Ljava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method private readString(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;)V
    .registers 6

    .line 4605
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 4607
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, v1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    .line 4608
    :cond_12
    iget-boolean p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->lite:Z

    if-eqz p0, :cond_22

    .line 4611
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, v1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    .line 4615
    :cond_22
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    invoke-static {p1, v0, v1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method private readStringList(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Reader;)V
    .registers 6

    .line 4620
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 4621
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 4622
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p0

    .line 4621
    invoke-interface {p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readStringListRequireUtf8(Ljava/util/List;)V

    return-void

    .line 4624
    :cond_14
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p0

    invoke-interface {p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readStringList(Ljava/util/List;)V

    return-void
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
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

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
    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    or-int/2addr p0, p2

    .line 4825
    invoke-static {p1, v0, v1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private setOneofPresent(Ljava/lang/Object;II)V
    .registers 6

    .line 4843
    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4844
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private slowPositionForFieldNumber(II)I
    .registers 7

    .line 4862
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    :goto_7
    if-gt p2, v0, :cond_20

    add-int v1, v0, p2

    ushr-int/lit8 v1, v1, 0x1

    mul-int/lit8 v2, v1, 0x3

    .line 4867
    invoke-direct {p0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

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
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4270
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void
.end method

.method private storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8

    .line 4296
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4297
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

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
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x1

    aget p0, p0, p1

    return p0
.end method

.method private writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    .line 2081
    iget-boolean v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_22

    .line 2082
    iget-object v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v2

    .line 2083
    invoke-virtual {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22

    .line 2084
    invoke-virtual {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2085
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    move-object v8, v2

    goto :goto_24

    :cond_22
    const/4 v3, 0x0

    const/4 v8, 0x0

    .line 2091
    :goto_24
    iget-object v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v9, v2

    .line 2092
    sget-object v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const v11, 0xfffff

    move v4, v11

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_2f
    if-ge v2, v9, :cond_4e4

    .line 2094
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v13

    .line 2095
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v14

    .line 2096
    invoke-static {v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v15

    const/16 v7, 0x11

    if-gt v15, v7, :cond_64

    .line 2100
    iget-object v7, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v16, v2, 0x2

    aget v7, v7, v16

    const/16 v16, 0x1

    and-int v12, v7, v11

    if-eq v12, v4, :cond_58

    if-ne v12, v11, :cond_51

    const/4 v5, 0x0

    goto :goto_57

    :cond_51
    int-to-long v4, v12

    .line 2112
    invoke-virtual {v10, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    move v5, v4

    :goto_57
    move v4, v12

    :cond_58
    ushr-int/lit8 v7, v7, 0x14

    shl-int v7, v16, v7

    move/from16 v17, v7

    move-object v7, v3

    move v3, v4

    move v4, v5

    move/from16 v5, v17

    goto :goto_6a

    :cond_64
    const/16 v16, 0x1

    move-object v7, v3

    move v3, v4

    move v4, v5

    const/4 v5, 0x0

    :goto_6a
    if-eqz v7, :cond_88

    .line 2119
    iget-object v12, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v12, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v12

    if-gt v12, v14, :cond_88

    .line 2120
    iget-object v12, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v12, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2121
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_86

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    goto :goto_6a

    :cond_86
    const/4 v7, 0x0

    goto :goto_6a

    .line 2123
    :cond_88
    invoke-static {v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v12

    packed-switch v15, :pswitch_data_502

    :cond_8f
    :goto_8f
    const/4 v15, 0x0

    goto/16 :goto_4dd

    .line 2463
    :pswitch_92
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2465
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    .line 2464
    invoke-interface {v6, v14, v5, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto :goto_8f

    .line 2458
    :pswitch_a4
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2459
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto :goto_8f

    .line 2453
    :pswitch_b2
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2454
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto :goto_8f

    .line 2448
    :pswitch_c0
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2449
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto :goto_8f

    .line 2443
    :pswitch_ce
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2444
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto :goto_8f

    .line 2438
    :pswitch_dc
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2439
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto :goto_8f

    .line 2433
    :pswitch_ea
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2434
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto :goto_8f

    .line 2428
    :pswitch_f8
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2429
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    goto :goto_8f

    .line 2422
    :pswitch_108
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2423
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 2424
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    invoke-interface {v6, v14, v5, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2417
    :pswitch_11b
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2418
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v14, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2412
    :pswitch_12a
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2413
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_8f

    .line 2407
    :pswitch_139
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2408
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_8f

    .line 2402
    :pswitch_148
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2403
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_8f

    .line 2397
    :pswitch_157
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2398
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_8f

    .line 2392
    :pswitch_166
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2393
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_8f

    .line 2387
    :pswitch_175
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2388
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_8f

    .line 2382
    :pswitch_184
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2383
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_8f

    .line 2377
    :pswitch_193
    invoke-direct {v0, v1, v14, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2378
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_8f

    .line 2374
    :pswitch_1a2
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v6, v14, v5, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeMapHelper(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_8f

    .line 2367
    :pswitch_1ab
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2368
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2370
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v13

    .line 2366
    invoke-static {v5, v12, v6, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2363
    :pswitch_1be
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    move/from16 v14, v16

    .line 2362
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1cf
    move/from16 v14, v16

    .line 2359
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2358
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1e0
    move/from16 v14, v16

    .line 2355
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2354
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1f1
    move/from16 v14, v16

    .line 2351
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2350
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_202
    move/from16 v14, v16

    .line 2347
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2346
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_213
    move/from16 v14, v16

    .line 2343
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2342
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_224
    move/from16 v14, v16

    .line 2339
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2338
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_235
    move/from16 v14, v16

    .line 2334
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2333
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_246
    move/from16 v14, v16

    .line 2330
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2329
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_257
    move/from16 v14, v16

    .line 2326
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2325
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_268
    move/from16 v14, v16

    .line 2322
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2321
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_279
    move/from16 v14, v16

    .line 2318
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2317
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_28a
    move/from16 v14, v16

    .line 2314
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2313
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_29b
    move/from16 v14, v16

    .line 2310
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2309
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    .line 2305
    :pswitch_2ac
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    .line 2304
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    :goto_2ba
    move v15, v14

    goto/16 :goto_4dd

    :pswitch_2bd
    const/4 v14, 0x0

    .line 2301
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2300
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2cc
    const/4 v14, 0x0

    .line 2297
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2296
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2db
    const/4 v14, 0x0

    .line 2293
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2292
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2ea
    const/4 v14, 0x0

    .line 2289
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2288
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2f9
    const/4 v14, 0x0

    .line 2285
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2284
    invoke-static {v5, v12, v6, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    .line 2281
    :pswitch_308
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2280
    invoke-static {v5, v12, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2274
    :pswitch_317
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2275
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2277
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v13

    .line 2273
    invoke-static {v5, v12, v6, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2270
    :pswitch_32a
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2269
    invoke-static {v5, v12, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2266
    :pswitch_339
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v15, 0x0

    .line 2265
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_349
    const/4 v15, 0x0

    .line 2262
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2261
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_359
    const/4 v15, 0x0

    .line 2258
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2257
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_369
    const/4 v15, 0x0

    .line 2254
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2253
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_379
    const/4 v15, 0x0

    .line 2250
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2249
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_389
    const/4 v15, 0x0

    .line 2246
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2245
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_399
    const/4 v15, 0x0

    .line 2242
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2241
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_3a9
    const/4 v15, 0x0

    .line 2238
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2237
    invoke-static {v5, v12, v6, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_3b9
    const/4 v15, 0x0

    .line 2230
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2233
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    .line 2232
    invoke-interface {v6, v14, v5, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_4dd

    :pswitch_3cd
    const/4 v15, 0x0

    .line 2224
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2226
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    :cond_3db
    :goto_3db
    move-object/from16 v0, p0

    goto/16 :goto_4dd

    :pswitch_3df
    const/4 v15, 0x0

    .line 2218
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2220
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto :goto_3db

    :pswitch_3ee
    const/4 v15, 0x0

    .line 2212
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2214
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto :goto_3db

    :pswitch_3fd
    const/4 v15, 0x0

    .line 2206
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2208
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto :goto_3db

    :pswitch_40c
    const/4 v15, 0x0

    .line 2200
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2202
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto :goto_3db

    :pswitch_41b
    const/4 v15, 0x0

    .line 2194
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2196
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto :goto_3db

    :pswitch_42a
    const/4 v15, 0x0

    .line 2188
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2190
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    goto :goto_3db

    :pswitch_43b
    const/4 v15, 0x0

    .line 2181
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2183
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 2184
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    invoke-interface {v6, v14, v5, v12}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_4dd

    :pswitch_44f
    const/4 v15, 0x0

    .line 2175
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2177
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v14, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_4dd

    :pswitch_45f
    const/4 v15, 0x0

    .line 2169
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2171
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_3db

    :pswitch_46f
    const/4 v15, 0x0

    .line 2163
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2165
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_3db

    :pswitch_47f
    const/4 v15, 0x0

    .line 2157
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2159
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_3db

    :pswitch_48f
    const/4 v15, 0x0

    .line 2151
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2153
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_3db

    :pswitch_49f
    const/4 v15, 0x0

    .line 2145
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2147
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_3db

    :pswitch_4af
    const/4 v15, 0x0

    .line 2139
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2141
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_3db

    :pswitch_4bf
    const/4 v15, 0x0

    .line 2133
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2135
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_3db

    :pswitch_4cf
    const/4 v15, 0x0

    .line 2127
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2129
    invoke-static {v1, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    :cond_4dd
    :goto_4dd
    add-int/lit8 v2, v2, 0x3

    move v5, v4

    move v4, v3

    move-object v3, v7

    goto/16 :goto_2f

    :cond_4e4
    :goto_4e4
    if-eqz v3, :cond_4fb

    .line 2474
    iget-object v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v6, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2475
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    move-object v3, v2

    goto :goto_4e4

    :cond_4f9
    const/4 v3, 0x0

    goto :goto_4e4

    .line 2477
    :cond_4fb
    iget-object v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void

    nop

    :pswitch_data_502
    .packed-switch 0x0
        :pswitch_4cf
        :pswitch_4bf
        :pswitch_4af
        :pswitch_49f
        :pswitch_48f
        :pswitch_47f
        :pswitch_46f
        :pswitch_45f
        :pswitch_44f
        :pswitch_43b
        :pswitch_42a
        :pswitch_41b
        :pswitch_40c
        :pswitch_3fd
        :pswitch_3ee
        :pswitch_3df
        :pswitch_3cd
        :pswitch_3b9
        :pswitch_3a9
        :pswitch_399
        :pswitch_389
        :pswitch_379
        :pswitch_369
        :pswitch_359
        :pswitch_349
        :pswitch_339
        :pswitch_32a
        :pswitch_317
        :pswitch_308
        :pswitch_2f9
        :pswitch_2ea
        :pswitch_2db
        :pswitch_2cc
        :pswitch_2bd
        :pswitch_2ac
        :pswitch_29b
        :pswitch_28a
        :pswitch_279
        :pswitch_268
        :pswitch_257
        :pswitch_246
        :pswitch_235
        :pswitch_224
        :pswitch_213
        :pswitch_202
        :pswitch_1f1
        :pswitch_1e0
        :pswitch_1cf
        :pswitch_1be
        :pswitch_1ab
        :pswitch_1a2
        :pswitch_193
        :pswitch_184
        :pswitch_175
        :pswitch_166
        :pswitch_157
        :pswitch_148
        :pswitch_139
        :pswitch_12a
        :pswitch_11b
        :pswitch_108
        :pswitch_f8
        :pswitch_ea
        :pswitch_dc
        :pswitch_ce
        :pswitch_c0
        :pswitch_b2
        :pswitch_a4
        :pswitch_92
    .end packed-switch
.end method

.method private writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 13

    .line 2482
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    .line 2486
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 2487
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 2488
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21

    .line 2489
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2490
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_23

    :cond_21
    move-object v0, v1

    move-object v2, v0

    .line 2494
    :goto_23
    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x3

    :goto_28
    if-ltz v3, :cond_58c

    .line 2495
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v4

    .line 2496
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    :goto_32
    if-eqz v2, :cond_50

    .line 2499
    iget-object v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v6

    if-le v6, v5, :cond_50

    .line 2500
    iget-object v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, p2, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2501
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_32

    :cond_4e
    move-object v2, v1

    goto :goto_32

    .line 2504
    :cond_50
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v6, :pswitch_data_5a4

    goto/16 :goto_588

    .line 2915
    :pswitch_5b
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2918
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2919
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2916
    invoke-interface {p2, v5, v4, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2910
    :pswitch_72
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2911
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_588

    .line 2905
    :pswitch_85
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2906
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_588

    .line 2900
    :pswitch_98
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2901
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_588

    .line 2895
    :pswitch_ab
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2896
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_588

    .line 2890
    :pswitch_be
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2891
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_588

    .line 2885
    :pswitch_d1
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2886
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_588

    .line 2879
    :pswitch_e4
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2881
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    .line 2880
    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    goto/16 :goto_588

    .line 2873
    :pswitch_f9
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2874
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2875
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v4, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2868
    :pswitch_110
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2869
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, v5, v4, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_588

    .line 2863
    :pswitch_123
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2864
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_588

    .line 2858
    :pswitch_136
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2859
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_588

    .line 2853
    :pswitch_149
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2854
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_588

    .line 2848
    :pswitch_15c
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2849
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_588

    .line 2843
    :pswitch_16f
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2844
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_588

    .line 2838
    :pswitch_182
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2839
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_588

    .line 2833
    :pswitch_195
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2834
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_588

    .line 2828
    :pswitch_1a8
    invoke-direct {p0, p1, v5, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2829
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_588

    .line 2825
    :pswitch_1bb
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, p2, v5, v4, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeMapHelper(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_588

    .line 2818
    :pswitch_1c8
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2819
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2821
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2817
    invoke-static {v5, v4, p2, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2811
    :pswitch_1df
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2812
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2810
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2804
    :pswitch_1f2
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2805
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2803
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2797
    :pswitch_205
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2798
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2796
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2790
    :pswitch_218
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2791
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2789
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2783
    :pswitch_22b
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2784
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2782
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2776
    :pswitch_23e
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2777
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2775
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2769
    :pswitch_251
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2770
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2768
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2761
    :pswitch_264
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2762
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2760
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2754
    :pswitch_277
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2755
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2753
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2747
    :pswitch_28a
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2748
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2746
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2740
    :pswitch_29d
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2741
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2739
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2733
    :pswitch_2b0
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2734
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2732
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2726
    :pswitch_2c3
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2727
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2725
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2719
    :pswitch_2d6
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2720
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2718
    invoke-static {v5, v4, p2, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2712
    :pswitch_2e9
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2713
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2711
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2705
    :pswitch_2fc
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2706
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2704
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2698
    :pswitch_30f
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2699
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2697
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2691
    :pswitch_322
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2692
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2690
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2684
    :pswitch_335
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2685
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2683
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2677
    :pswitch_348
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2678
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2676
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2671
    :pswitch_35b
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2672
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2670
    invoke-static {v5, v4, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_588

    .line 2664
    :pswitch_36e
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2665
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2667
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2663
    invoke-static {v5, v4, p2, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2658
    :pswitch_385
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2659
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2657
    invoke-static {v5, v4, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_588

    .line 2651
    :pswitch_398
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2652
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2650
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2644
    :pswitch_3ab
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2645
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2643
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2637
    :pswitch_3be
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2638
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2636
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2630
    :pswitch_3d1
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2631
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2629
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2623
    :pswitch_3e4
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2624
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2622
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2616
    :pswitch_3f7
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2617
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2615
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2609
    :pswitch_40a
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2610
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2608
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2602
    :pswitch_41d
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2603
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2601
    invoke-static {v5, v4, p2, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_588

    .line 2593
    :pswitch_430
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2596
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2597
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2594
    invoke-interface {p2, v5, v4, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2588
    :pswitch_447
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2589
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_588

    .line 2583
    :pswitch_45a
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2584
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_588

    .line 2578
    :pswitch_46d
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2579
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_588

    .line 2573
    :pswitch_480
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2574
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_588

    .line 2568
    :pswitch_493
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2569
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_588

    .line 2563
    :pswitch_4a6
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2564
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_588

    .line 2557
    :pswitch_4b9
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2559
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    .line 2558
    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    goto/16 :goto_588

    .line 2551
    :pswitch_4ce
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2552
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2553
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v4, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_588

    .line 2546
    :pswitch_4e5
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2547
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, v5, v4, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_588

    .line 2541
    :pswitch_4f8
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2542
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_588

    .line 2536
    :pswitch_50b
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2537
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto :goto_588

    .line 2531
    :pswitch_51d
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2532
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto :goto_588

    .line 2526
    :pswitch_52f
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2527
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto :goto_588

    .line 2521
    :pswitch_541
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2522
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto :goto_588

    .line 2516
    :pswitch_553
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2517
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto :goto_588

    .line 2511
    :pswitch_565
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2512
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto :goto_588

    .line 2506
    :pswitch_577
    invoke-direct {p0, p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_588

    .line 2507
    invoke-static {v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    :cond_588
    :goto_588
    add-int/lit8 v3, v3, -0x3

    goto/16 :goto_28

    :cond_58c
    :goto_58c
    if-eqz v2, :cond_5a3

    .line 2927
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p1, p2, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2928
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5a1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    move-object v2, p1

    goto :goto_58c

    :cond_5a1
    move-object v2, v1

    goto :goto_58c

    :cond_5a3
    return-void

    :pswitch_data_5a4
    .packed-switch 0x0
        :pswitch_577
        :pswitch_565
        :pswitch_553
        :pswitch_541
        :pswitch_52f
        :pswitch_51d
        :pswitch_50b
        :pswitch_4f8
        :pswitch_4e5
        :pswitch_4ce
        :pswitch_4b9
        :pswitch_4a6
        :pswitch_493
        :pswitch_480
        :pswitch_46d
        :pswitch_45a
        :pswitch_447
        :pswitch_430
        :pswitch_41d
        :pswitch_40a
        :pswitch_3f7
        :pswitch_3e4
        :pswitch_3d1
        :pswitch_3be
        :pswitch_3ab
        :pswitch_398
        :pswitch_385
        :pswitch_36e
        :pswitch_35b
        :pswitch_348
        :pswitch_335
        :pswitch_322
        :pswitch_30f
        :pswitch_2fc
        :pswitch_2e9
        :pswitch_2d6
        :pswitch_2c3
        :pswitch_2b0
        :pswitch_29d
        :pswitch_28a
        :pswitch_277
        :pswitch_264
        :pswitch_251
        :pswitch_23e
        :pswitch_22b
        :pswitch_218
        :pswitch_205
        :pswitch_1f2
        :pswitch_1df
        :pswitch_1c8
        :pswitch_1bb
        :pswitch_1a8
        :pswitch_195
        :pswitch_182
        :pswitch_16f
        :pswitch_15c
        :pswitch_149
        :pswitch_136
        :pswitch_123
        :pswitch_110
        :pswitch_f9
        :pswitch_e4
        :pswitch_d1
        :pswitch_be
        :pswitch_ab
        :pswitch_98
        :pswitch_85
        :pswitch_72
        :pswitch_5b
    .end packed-switch
.end method

.method private writeMapHelper(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V
    .registers 6

    if-eqz p3, :cond_15

    .line 2936
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 2938
    invoke-direct {p0, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p4

    invoke-interface {v0, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 2939
    invoke-interface {p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const/4 p3, 0x0

    .line 2936
    invoke-interface {p1, p2, p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMap(ILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    :cond_15
    return-void
.end method

.method private writeString(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 4597
    instance-of p0, p2, Ljava/lang/String;

    if-eqz p0, :cond_a

    .line 4598
    check-cast p2, Ljava/lang/String;

    invoke-interface {p3, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    return-void

    .line 4600
    :cond_a
    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-interface {p3, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method private writeUnknownInMessageTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 2945
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    .line 802
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_11

    .line 804
    invoke-direct {p0, p1, p2, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->equals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v2, v2, 0x3

    goto :goto_5

    .line 809
    :cond_11
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 810
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 811
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    return v1

    .line 815
    :cond_24
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_39

    .line 816
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p1

    .line 817
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 818
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_39
    const/4 p0, 0x1

    return p0
.end method

.method public getSerializedSize(Ljava/lang/Object;)I
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1468
    sget-object v6, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const/4 v7, 0x0

    const v8, 0xfffff

    move v2, v7

    move v4, v2

    move v9, v4

    move v3, v8

    .line 1471
    :goto_e
    iget-object v5, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v5, v5

    if-ge v2, v5, :cond_55b

    .line 1472
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5

    .line 1473
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v10

    .line 1474
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v11

    .line 1477
    iget-object v12, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v13, v2, 0x2

    aget v12, v12, v13

    and-int v13, v12, v8

    const/16 v14, 0x11

    const/4 v15, 0x1

    if-gt v10, v14, :cond_40

    if-eq v13, v3, :cond_39

    if-ne v13, v8, :cond_32

    move v4, v7

    goto :goto_38

    :cond_32
    int-to-long v3, v13

    .line 1489
    invoke-virtual {v6, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    move v4, v3

    :goto_38
    move v3, v13

    :cond_39
    ushr-int/lit8 v12, v12, 0x14

    shl-int v12, v15, v12

    :goto_3d
    move/from16 v16, v9

    goto :goto_42

    :cond_40
    move v12, v7

    goto :goto_3d

    .line 1495
    :goto_42
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    .line 1498
    sget-object v5, Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;

    .line 1497
    invoke-virtual {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;->id()I

    move-result v5

    if-lt v10, v5, :cond_57

    sget-object v5, Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;

    .line 1498
    invoke-virtual {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldType;->id()I

    move-result v5

    if-gt v10, v5, :cond_57

    goto :goto_58

    :cond_57
    move v13, v7

    :goto_58
    const/4 v5, 0x0

    const-wide/16 v14, 0x0

    packed-switch v10, :pswitch_data_576

    goto/16 :goto_552

    .line 2037
    :pswitch_60
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2041
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 2042
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 2039
    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    :goto_74
    add-int v9, v16, v5

    goto/16 :goto_554

    .line 2032
    :pswitch_78
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2033
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v5

    goto :goto_74

    .line 2027
    :pswitch_87
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2028
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v5

    goto :goto_74

    .line 2022
    :pswitch_96
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2023
    invoke-static {v11, v14, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v5

    goto :goto_74

    .line 2017
    :pswitch_a1
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2018
    invoke-static {v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v5

    goto :goto_74

    .line 2012
    :pswitch_ac
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2013
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v5

    goto :goto_74

    .line 2007
    :pswitch_bb
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2008
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v5

    goto :goto_74

    .line 2000
    :pswitch_ca
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2003
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    .line 2002
    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v5

    goto :goto_74

    .line 1994
    :pswitch_db
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1995
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1996
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto :goto_74

    .line 1984
    :pswitch_ee
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1985
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1986
    instance-of v8, v5, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v8, :cond_104

    .line 1987
    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v5

    goto/16 :goto_74

    .line 1989
    :cond_104
    check-cast v5, Ljava/lang/String;

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v5

    goto/16 :goto_74

    .line 1979
    :pswitch_10c
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    const/4 v5, 0x1

    .line 1980
    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v5

    goto/16 :goto_74

    .line 1974
    :pswitch_119
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1975
    invoke-static {v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v5

    goto/16 :goto_74

    .line 1969
    :pswitch_125
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1970
    invoke-static {v11, v14, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1964
    :pswitch_131
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1965
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v5

    goto/16 :goto_74

    .line 1959
    :pswitch_141
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1960
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1954
    :pswitch_151
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1955
    invoke-static {v1, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1949
    :pswitch_161
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v8

    if-eqz v8, :cond_552

    .line 1950
    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v5

    goto/16 :goto_74

    .line 1944
    :pswitch_16d
    invoke-direct {v0, v1, v11, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    const-wide/16 v8, 0x0

    .line 1945
    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v5

    goto/16 :goto_74

    .line 1939
    :pswitch_17b
    iget-object v5, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    .line 1941
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v9

    .line 1940
    invoke-interface {v5, v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    goto/16 :goto_74

    .line 1934
    :pswitch_18b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1935
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1932
    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    .line 1918
    :pswitch_19b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1917
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1920
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1af

    int-to-long v8, v13

    .line 1921
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1924
    :cond_1af
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1925
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    :goto_1b7
    add-int/2addr v8, v9

    add-int/2addr v8, v5

    add-int v9, v16, v8

    goto/16 :goto_554

    .line 1902
    :pswitch_1bd
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1901
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1904
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1d1

    int-to-long v8, v13

    .line 1905
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1908
    :cond_1d1
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1909
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1886
    :pswitch_1da
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1885
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1888
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1ee

    int-to-long v8, v13

    .line 1889
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1892
    :cond_1ee
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1893
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1870
    :pswitch_1f7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1869
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1872
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_20b

    int-to-long v8, v13

    .line 1873
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1876
    :cond_20b
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1877
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1854
    :pswitch_214
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1853
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1856
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_228

    int-to-long v8, v13

    .line 1857
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1860
    :cond_228
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1861
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1838
    :pswitch_231
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1837
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1840
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_245

    int-to-long v8, v13

    .line 1841
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1844
    :cond_245
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1845
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1822
    :pswitch_24f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1821
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeBoolListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1824
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_263

    int-to-long v8, v13

    .line 1825
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1828
    :cond_263
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1829
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1806
    :pswitch_26d
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1805
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1808
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_281

    int-to-long v8, v13

    .line 1809
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1812
    :cond_281
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1813
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1790
    :pswitch_28b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1789
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1792
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_29f

    int-to-long v8, v13

    .line 1793
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1796
    :cond_29f
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1797
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1774
    :pswitch_2a9
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1773
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1776
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2bd

    int-to-long v8, v13

    .line 1777
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1780
    :cond_2bd
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1781
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1758
    :pswitch_2c7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1757
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1760
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2db

    int-to-long v8, v13

    .line 1761
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1764
    :cond_2db
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1765
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1742
    :pswitch_2e5
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1741
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1744
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2f9

    int-to-long v8, v13

    .line 1745
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1748
    :cond_2f9
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1749
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1726
    :pswitch_303
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1725
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1728
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_317

    int-to-long v8, v13

    .line 1729
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1732
    :cond_317
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1733
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1710
    :pswitch_321
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1709
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1712
    iget-boolean v8, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_335

    int-to-long v8, v13

    .line 1713
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1716
    :cond_335
    invoke-static {v11}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1717
    invoke-static {v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1704
    :pswitch_33f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1703
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1699
    :pswitch_34b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1698
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1694
    :pswitch_357
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1693
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1689
    :pswitch_363
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1688
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1684
    :pswitch_36f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1683
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumList(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1679
    :pswitch_37b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1678
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1674
    :pswitch_387
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1673
    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeByteStringList(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_74

    .line 1669
    :pswitch_393
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1668
    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    .line 1664
    :pswitch_3a3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeStringList(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_74

    .line 1660
    :pswitch_3af
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1659
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeBoolList(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1655
    :pswitch_3bb
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1654
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1650
    :pswitch_3c7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1649
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1645
    :pswitch_3d3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1644
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1640
    :pswitch_3df
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1639
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1635
    :pswitch_3eb
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1634
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1630
    :pswitch_3f7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1629
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1625
    :pswitch_403
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1624
    invoke-static {v11, v5, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    :pswitch_40f
    move v5, v12

    .line 1613
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1618
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 1619
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1616
    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    :pswitch_426
    move v5, v12

    .line 1607
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1609
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v0

    :goto_435
    add-int v9, v16, v0

    move-object/from16 v0, p0

    goto/16 :goto_554

    :cond_43b
    move-object/from16 v0, p0

    goto/16 :goto_552

    :pswitch_43f
    move v5, v12

    .line 1601
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1603
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v0

    goto :goto_435

    :pswitch_44f
    move v5, v12

    .line 1595
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1597
    invoke-static {v11, v14, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v0

    :goto_45a
    add-int v9, v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_554

    :cond_462
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_552

    :pswitch_468
    move v5, v12

    .line 1589
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1591
    invoke-static {v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v0

    goto :goto_45a

    :pswitch_474
    move v5, v12

    .line 1583
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1585
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_435

    :pswitch_484
    move v5, v12

    .line 1577
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1579
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v0

    goto :goto_435

    :pswitch_494
    move v5, v12

    .line 1570
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1572
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    .line 1573
    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v0

    goto :goto_435

    :pswitch_4a6
    move v5, v12

    .line 1563
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1565
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1566
    invoke-direct {v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    invoke-static {v11, v5, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    :pswitch_4bb
    move v5, v12

    .line 1552
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1554
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 1555
    instance-of v5, v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v5, :cond_4d2

    .line 1556
    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v0

    goto/16 :goto_435

    .line 1558
    :cond_4d2
    check-cast v0, Ljava/lang/String;

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v0

    goto/16 :goto_435

    :pswitch_4da
    move v5, v12

    .line 1546
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    const/4 v5, 0x1

    .line 1548
    invoke-static {v11, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_4e8
    move v5, v12

    .line 1540
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1542
    invoke-static {v11, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_4f5
    move v5, v12

    .line 1534
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1536
    invoke-static {v11, v14, v15}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_502
    move v5, v12

    .line 1528
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1530
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    goto/16 :goto_435

    :pswitch_513
    move v5, v12

    .line 1522
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1524
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v0

    goto/16 :goto_435

    :pswitch_524
    move v5, v12

    .line 1516
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1518
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v0

    goto/16 :goto_435

    :pswitch_535
    move v8, v5

    move v5, v12

    .line 1510
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1512
    invoke-static {v11, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_543
    move v5, v12

    .line 1504
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    const-wide/16 v8, 0x0

    .line 1506
    invoke-static {v11, v8, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v5

    goto/16 :goto_74

    :cond_552
    :goto_552
    move/from16 v9, v16

    :goto_554
    add-int/lit8 v2, v2, 0x3

    const v8, 0xfffff

    goto/16 :goto_e

    :cond_55b
    move/from16 v16, v9

    .line 2050
    iget-object v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getUnknownFieldsSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v2

    add-int v9, v16, v2

    .line 2052
    iget-boolean v2, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_574

    .line 2053
    iget-object v0, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->getSerializedSize()I

    move-result v0

    add-int/2addr v9, v0

    :cond_574
    return v9

    nop

    :pswitch_data_576
    .packed-switch 0x0
        :pswitch_543
        :pswitch_535
        :pswitch_524
        :pswitch_513
        :pswitch_502
        :pswitch_4f5
        :pswitch_4e8
        :pswitch_4da
        :pswitch_4bb
        :pswitch_4a6
        :pswitch_494
        :pswitch_484
        :pswitch_474
        :pswitch_468
        :pswitch_44f
        :pswitch_43f
        :pswitch_426
        :pswitch_40f
        :pswitch_403
        :pswitch_3f7
        :pswitch_3eb
        :pswitch_3df
        :pswitch_3d3
        :pswitch_3c7
        :pswitch_3bb
        :pswitch_3af
        :pswitch_3a3
        :pswitch_393
        :pswitch_387
        :pswitch_37b
        :pswitch_36f
        :pswitch_363
        :pswitch_357
        :pswitch_34b
        :pswitch_33f
        :pswitch_321
        :pswitch_303
        :pswitch_2e5
        :pswitch_2c7
        :pswitch_2a9
        :pswitch_28b
        :pswitch_26d
        :pswitch_24f
        :pswitch_231
        :pswitch_214
        :pswitch_1f7
        :pswitch_1da
        :pswitch_1bd
        :pswitch_19b
        :pswitch_18b
        :pswitch_17b
        :pswitch_16d
        :pswitch_161
        :pswitch_151
        :pswitch_141
        :pswitch_131
        :pswitch_125
        :pswitch_119
        :pswitch_10c
        :pswitch_ee
        :pswitch_db
        :pswitch_ca
        :pswitch_bb
        :pswitch_ac
        :pswitch_a1
        :pswitch_96
        :pswitch_87
        :pswitch_78
        :pswitch_60
    .end packed-switch
.end method

.method public hashCode(Ljava/lang/Object;)I
    .registers 10

    .line 956
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v1, v0, :cond_22d

    .line 958
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 959
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v4

    .line 961
    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    .line 963
    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/16 v7, 0x25

    packed-switch v3, :pswitch_data_24c

    goto/16 :goto_229

    .line 1163
    :pswitch_1e
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1164
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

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
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1159
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1153
    :pswitch_42
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1154
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1148
    :pswitch_4f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1149
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1143
    :pswitch_60
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1144
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1138
    :pswitch_6d
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1139
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1133
    :pswitch_7a
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1134
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1128
    :pswitch_87
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1129
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1122
    :pswitch_98
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1123
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x35

    .line 1124
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1116
    :pswitch_a9
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1118
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1111
    :pswitch_bd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1112
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    .line 1106
    :pswitch_cf
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1107
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1101
    :pswitch_dd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1102
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1096
    :pswitch_ef
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1097
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1091
    :pswitch_fd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1092
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1086
    :pswitch_10f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1087
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1081
    :pswitch_121
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1082
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    .line 1074
    :pswitch_133
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1077
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_149
    mul-int/lit8 v2, v2, 0x35

    .line 1071
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_155
    mul-int/lit8 v2, v2, 0x35

    .line 1068
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1029
    :pswitch_161
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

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
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_17c
    mul-int/lit8 v2, v2, 0x35

    .line 1020
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_184
    mul-int/lit8 v2, v2, 0x35

    .line 1017
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_190
    mul-int/lit8 v2, v2, 0x35

    .line 1014
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_198
    mul-int/lit8 v2, v2, 0x35

    .line 1011
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a0
    mul-int/lit8 v2, v2, 0x35

    .line 1008
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a8
    mul-int/lit8 v2, v2, 0x35

    .line 1005
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 997
    :pswitch_1b4
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16b

    .line 999
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_16b

    :pswitch_1bf
    mul-int/lit8 v2, v2, 0x35

    .line 992
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1cd
    mul-int/lit8 v2, v2, 0x35

    .line 989
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1d9
    mul-int/lit8 v2, v2, 0x35

    .line 986
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1e1
    mul-int/lit8 v2, v2, 0x35

    .line 983
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1ed
    mul-int/lit8 v2, v2, 0x35

    .line 980
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1f5
    mul-int/lit8 v2, v2, 0x35

    .line 977
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_201
    mul-int/lit8 v2, v2, 0x35

    .line 974
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_20d
    mul-int/lit8 v2, v2, 0x35

    .line 971
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_219
    mul-int/lit8 v2, v2, 0x35

    .line 968
    invoke-static {p1, v5, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    .line 967
    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :cond_229
    :goto_229
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_5

    :cond_22d
    mul-int/lit8 v2, v2, 0x35

    .line 1174
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v2, v0

    .line 1176
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_24b

    mul-int/lit8 v2, v2, 0x35

    .line 1177
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->hashCode()I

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
    iget v5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v6, 0x1

    if-ge v2, v5, :cond_9c

    .line 4486
    iget-object v5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v9, v5, v2

    .line 4487
    invoke-direct {p0, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 4488
    invoke-direct {p0, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v13

    .line 4490
    iget-object v7, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v8, v9, 0x2

    aget v7, v7, v8

    and-int v8, v7, v0

    ushr-int/lit8 v7, v7, 0x14

    shl-int v12, v6, v7

    if-eq v8, v3, :cond_32

    if-eq v8, v0, :cond_2f

    .line 4496
    sget-object v3, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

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
    invoke-static {v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isRequired(I)Z

    move-result v3

    move-object v7, p0

    move-object v8, p1

    if-eqz v3, :cond_43

    .line 4501
    invoke-direct/range {v7 .. v12}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-nez p0, :cond_43

    return v1

    .line 4510
    :cond_43
    invoke-static {v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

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
    invoke-direct {v7, v8, v13, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMapInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4527
    :cond_6b
    invoke-direct {v7, v8, v5, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4528
    invoke-direct {v7, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Schema;)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4521
    :cond_7c
    invoke-direct {v7, v8, v13, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isListInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4513
    :cond_83
    invoke-direct/range {v7 .. v12}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4515
    invoke-direct {v7, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/Schema;)Z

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
    iget-boolean p0, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz p0, :cond_af

    .line 4543
    iget-object p0, v7, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result p0

    if-nez p0, :cond_af

    return v1

    :cond_af
    return v6
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .registers 9

    .line 4308
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_8e

    .line 4314
    :cond_8
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_18

    .line 4315
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    .line 4316
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    .line 4317
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    .line 4318
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 4321
    :cond_18
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    :goto_1c
    if-ge v1, v0, :cond_80

    .line 4323
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    .line 4324
    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 4325
    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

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
    sget-object v2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_7d

    .line 4376
    iget-object v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v6, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, p1, v3, v4, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_7d

    .line 4370
    :pswitch_4c
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->makeImmutableListAt(Ljava/lang/Object;J)V

    goto :goto_7d

    .line 4334
    :cond_52
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-direct {p0, p1, v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4335
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    goto :goto_7d

    .line 4328
    :cond_6a
    :pswitch_6a
    invoke-direct {p0, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4329
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    :cond_7d
    :goto_7d
    add-int/lit8 v1, v1, 0x3

    goto :goto_1c

    .line 4382
    :cond_80
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4383
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_8e

    .line 4384
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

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

.method public mergeFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 10

    .line 2952
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2954
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 2955
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeFromHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1185
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 1187
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 1189
    :goto_7
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    if-ge v0, v1, :cond_12

    .line 1191
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V

    add-int/lit8 v0, v0, 0x3

    goto :goto_7

    .line 1194
    :cond_12
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1196
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_20

    .line 1197
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->mergeExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_20
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)V
    .registers 13

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 4303
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    return-void
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 2

    .line 797
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;

    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-interface {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/NewInstanceSchema;->newInstance(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method parseMessage(Ljava/lang/Object;[BIIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move/from16 v15, p5

    move-object/from16 v7, p6

    .line 3938
    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3939
    sget-object v9, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const/16 v16, 0x0

    const/4 v11, -0x1

    move/from16 v3, p3

    move v5, v11

    move/from16 v6, v16

    move v12, v6

    move v13, v12

    const v8, 0xfffff

    :goto_1e
    if-ge v3, v4, :cond_45a

    add-int/lit8 v13, v3, 0x1

    .line 3946
    aget-byte v3, v2, v3

    if-gez v3, :cond_2c

    .line 3948
    invoke-static {v3, v2, v13, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 3949
    iget v3, v7, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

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

    invoke-direct {v0, v14, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->positionForFieldNumber(II)I

    move-result v5

    goto :goto_45

    .line 3956
    :cond_41
    invoke-direct {v0, v14}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v5

    :goto_45
    if-ne v5, v11, :cond_57

    move-object v10, v0

    move v2, v3

    move/from16 v17, v8

    move-object/from16 v24, v9

    move/from16 v19, v11

    move v0, v13

    move v9, v14

    move/from16 v8, v16

    move-object/from16 v13, p6

    goto/16 :goto_409

    .line 3963
    :cond_57
    iget-object v6, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v18, v5, 0x1

    aget v6, v6, v18

    move/from16 v18, v11

    .line 3964
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v11

    move/from16 v19, v3

    .line 3965
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/16 v10, 0x11

    if-gt v11, v10, :cond_2e0

    .line 3968
    iget-object v10, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v20, v5, 0x2

    aget v10, v10, v20

    ushr-int/lit8 v20, v10, 0x14

    const/4 v2, 0x1

    shl-int v20, v2, v20

    and-int v10, v10, v17

    if-eq v10, v8, :cond_94

    move/from16 v21, v13

    move/from16 v13, v17

    move-wide/from16 v22, v3

    if-eq v8, v13, :cond_88

    int-to-long v2, v8

    .line 3975
    invoke-virtual {v9, v1, v2, v3, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_88
    if-ne v10, v13, :cond_8d

    move/from16 v12, v16

    goto :goto_9b

    :cond_8d
    int-to-long v2, v10

    .line 3983
    invoke-virtual {v9, v1, v2, v3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    move v12, v2

    goto :goto_9b

    :cond_94
    move-wide/from16 v22, v3

    move/from16 v21, v13

    move/from16 v13, v17

    move v10, v8

    :goto_9b
    const/4 v2, 0x5

    packed-switch v11, :pswitch_data_4a8

    move-object/from16 v8, p6

    move v11, v5

    :goto_a2
    move-object v3, v9

    move/from16 v13, v19

    move-object/from16 v9, p2

    goto/16 :goto_2d1

    :pswitch_a9
    const/4 v2, 0x3

    if-ne v7, v2, :cond_dd

    .line 4117
    invoke-direct {v0, v1, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    shl-int/lit8 v3, v14, 0x3

    or-int/lit8 v7, v3, 0x4

    .line 4122
    invoke-direct {v0, v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move-object/from16 v4, p2

    move/from16 v6, p4

    move-object/from16 v8, p6

    move v11, v5

    move/from16 v5, v19

    .line 4120
    invoke-static/range {v2 .. v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;[BIIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object/from16 v25, v4

    move-object v4, v2

    move-object v2, v8

    move-object/from16 v8, v25

    .line 4128
    invoke-direct {v0, v1, v11, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    or-int v12, v12, v20

    move/from16 v4, p4

    move-object v7, v2

    move-object v2, v8

    :goto_d4
    move v8, v10

    move v6, v11

    move v5, v14

    move/from16 v11, v18

    move/from16 v13, v21

    goto/16 :goto_1e

    :cond_dd
    move v11, v5

    move-object/from16 v8, p6

    goto :goto_a2

    :pswitch_e1
    move-object/from16 v8, p2

    move-object/from16 v2, p6

    move v11, v5

    move/from16 v3, v19

    if-nez v7, :cond_113

    .line 4107
    invoke-static {v8, v3, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4108
    iget-wide v3, v2, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 4109
    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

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

    move v5, v14

    move/from16 v11, v18

    move/from16 v13, v21

    move-object v9, v2

    move-object v2, v8

    :goto_110
    move v8, v10

    goto/16 :goto_1e

    :cond_113
    move-object/from16 v25, v9

    move-object v9, v2

    move-object/from16 v2, v25

    :cond_118
    move-object v13, v9

    move-object v9, v8

    move-object v8, v13

    move v13, v3

    :cond_11c
    :goto_11c
    move-object v3, v2

    goto/16 :goto_2d1

    :pswitch_11f
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p6

    if-nez v7, :cond_118

    .line 4098
    invoke-static {v8, v3, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4099
    iget v6, v9, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4100
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    .line 4099
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_138
    or-int v12, v12, v20

    move/from16 v4, p4

    goto :goto_107

    :pswitch_13d
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p6

    if-nez v7, :cond_118

    .line 4079
    invoke-static {v8, v3, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4080
    iget v7, v9, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4081
    invoke-direct {v0, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 4082
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isLegacyEnumIsClosed(I)Z

    .line 4086
    invoke-virtual {v2, v1, v4, v5, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_138

    :pswitch_159
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    const/4 v6, 0x2

    move-object/from16 v9, p6

    if-ne v7, v6, :cond_118

    .line 4071
    invoke-static {v8, v3, v9}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4072
    iget-object v6, v9, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_138

    :pswitch_170
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    const/4 v6, 0x2

    move-object/from16 v9, p6

    if-ne v7, v6, :cond_1a7

    move-object v4, v1

    .line 4060
    invoke-direct {v0, v4, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 4063
    invoke-direct {v0, v11}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    move-object v6, v4

    move v4, v3

    move-object v3, v8

    move-object v8, v6

    move-object v6, v9

    move-object v9, v5

    move/from16 v5, p4

    .line 4062
    invoke-static/range {v1 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;[BIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v4, v1

    move-object v1, v3

    move-object v3, v6

    .line 4064
    invoke-direct {v0, v8, v11, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_197
    or-int v12, v12, v20

    move/from16 v4, p4

    move-object v7, v3

    move v6, v11

    move v5, v14

    move/from16 v11, v18

    move/from16 v13, v21

    move v3, v2

    move-object v2, v1

    move-object v1, v8

    goto/16 :goto_110

    :cond_1a7
    move-object/from16 v25, v8

    move-object v8, v1

    move-object/from16 v1, v25

    move-object/from16 v25, v9

    move-object v9, v2

    move v2, v3

    move-object/from16 v3, v25

    :cond_1b2
    move-object v13, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    move-object v3, v13

    move v13, v2

    goto/16 :goto_2d1

    :pswitch_1ba
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v2, v19

    move-wide/from16 v4, v22

    const/4 v13, 0x2

    move-object/from16 v1, p2

    if-ne v7, v13, :cond_1b2

    .line 4048
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v6

    if-eqz v6, :cond_1d2

    .line 4049
    invoke-static {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    goto :goto_1d6

    .line 4051
    :cond_1d2
    invoke-static {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeString([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4053
    :goto_1d6
    iget-object v6, v3, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v9, v8, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_197

    :pswitch_1dc
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v2, v19

    move-wide/from16 v5, v22

    move-object/from16 v1, p2

    if-nez v7, :cond_1b2

    .line 4040
    invoke-static {v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-wide/from16 v22, v5

    .line 4041
    iget-wide v4, v3, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_1fa

    const/4 v4, 0x1

    :goto_1f7
    move-wide/from16 v5, v22

    goto :goto_1fd

    :cond_1fa
    move/from16 v4, v16

    goto :goto_1f7

    :goto_1fd
    invoke-static {v8, v5, v6, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    goto :goto_197

    :pswitch_201
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v13, v19

    move-wide/from16 v5, v22

    move-object/from16 v1, p2

    if-ne v7, v2, :cond_217

    .line 4032
    invoke-static {v1, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v2

    invoke-virtual {v9, v8, v5, v6, v2}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-int/lit8 v2, v13, 0x4

    goto :goto_197

    :cond_217
    move-object/from16 v25, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    move-object/from16 v3, v25

    goto/16 :goto_2d1

    :pswitch_220
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v13, v19

    move-wide/from16 v5, v22

    const/4 v4, 0x1

    move-object/from16 v1, p2

    if-ne v7, v4, :cond_24e

    move-wide/from16 v22, v5

    .line 4023
    invoke-static {v1, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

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

    add-int/lit8 v3, v13, 0x8

    or-int v12, v12, v20

    move-object v4, v9

    move-object v9, v2

    move-object v2, v4

    :goto_249
    move/from16 v4, p4

    :goto_24b
    move-object v7, v8

    goto/16 :goto_d4

    :cond_24e
    move-object v2, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    goto/16 :goto_11c

    :pswitch_254
    move-object/from16 v8, p6

    move v11, v5

    move-object v2, v9

    move/from16 v13, v19

    move-wide/from16 v3, v22

    move-object/from16 v9, p2

    if-nez v7, :cond_11c

    .line 4014
    invoke-static {v9, v13, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 4015
    iget v6, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v2, v1, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v12, v12, v20

    move-object v3, v9

    move-object v9, v2

    move-object v2, v3

    move/from16 v4, p4

    move v3, v5

    goto :goto_24b

    :pswitch_272
    move-object/from16 v8, p6

    move v11, v5

    move-object v2, v9

    move/from16 v13, v19

    move-wide/from16 v3, v22

    move-object/from16 v9, p2

    if-nez v7, :cond_11c

    .line 4005
    invoke-static {v9, v13, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4006
    iget-wide v5, v8, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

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

    move v5, v14

    move/from16 v11, v18

    move/from16 v13, v21

    move-object v9, v3

    move v3, v7

    move-object v7, v8

    goto/16 :goto_110

    :pswitch_29e
    move-object/from16 v8, p6

    move v11, v5

    move-object v3, v9

    move/from16 v13, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p2

    if-ne v7, v2, :cond_2d1

    .line 3996
    invoke-static {v9, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-static {v1, v4, v5, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    add-int/lit8 v2, v13, 0x4

    :goto_2b3
    or-int v12, v12, v20

    move-object v4, v3

    move v3, v2

    move-object v2, v9

    move-object v9, v4

    goto :goto_249

    :pswitch_2ba
    move-object/from16 v8, p6

    move v11, v5

    move-object v3, v9

    move/from16 v13, v19

    move-wide/from16 v4, v22

    const/4 v2, 0x1

    move-object/from16 v9, p2

    if-ne v7, v2, :cond_2d1

    .line 3988
    invoke-static {v9, v13}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v6

    invoke-static {v1, v4, v5, v6, v7}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    add-int/lit8 v2, v13, 0x8

    goto :goto_2b3

    :cond_2d1
    :goto_2d1
    move-object/from16 v24, v3

    move/from16 v17, v10

    move v2, v13

    move v9, v14

    move/from16 v19, v18

    move-object v10, v0

    move-object v13, v8

    move v8, v11

    :goto_2dc
    move/from16 v0, v21

    goto/16 :goto_409

    :cond_2e0
    move v10, v8

    move/from16 v21, v13

    move/from16 v13, v19

    move v8, v5

    move-wide v4, v3

    move-object v3, v9

    move-object/from16 v9, p2

    const/16 v2, 0x1b

    if-ne v11, v2, :cond_33e

    const/4 v2, 0x2

    if-ne v7, v2, :cond_331

    .line 4139
    invoke-virtual {v3, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 4140
    invoke-interface {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v6

    if-nez v6, :cond_30f

    .line 4141
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_306

    const/16 v6, 0xa

    goto :goto_308

    :cond_306
    mul-int/lit8 v6, v6, 0x2

    .line 4143
    :goto_308
    invoke-interface {v2, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 4145
    invoke-virtual {v3, v1, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_30f
    move-object v6, v2

    .line 4149
    invoke-direct {v0, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v1

    move-object v2, v9

    move-object v9, v3

    move-object v3, v2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v4, v13

    move/from16 v2, v21

    .line 4148
    invoke-static/range {v1 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;I[BIILcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move/from16 v4, p4

    move v3, v1

    move v13, v2

    move v6, v8

    move v8, v10

    move v5, v14

    move/from16 v11, v18

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto/16 :goto_1e

    :cond_331
    move-object v9, v3

    move-object/from16 v24, v9

    move/from16 v17, v10

    move v3, v13

    move v9, v14

    move/from16 v19, v18

    move/from16 v18, v12

    goto/16 :goto_3ce

    :cond_33e
    move-object v9, v3

    move v3, v13

    move/from16 v2, v21

    const/16 v1, 0x31

    if-gt v11, v1, :cond_387

    move-object v1, v9

    move v13, v10

    int-to-long v9, v6

    move-object/from16 v24, v1

    move/from16 v17, v13

    move v6, v14

    move/from16 v19, v18

    move-object/from16 v1, p1

    move-object/from16 v14, p6

    move/from16 v18, v12

    move-wide v12, v4

    move/from16 v4, p4

    move v5, v2

    move-object/from16 v2, p2

    .line 4156
    invoke-direct/range {v0 .. v14}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move/from16 v21, v5

    move v9, v6

    if-eq v7, v3, :cond_37e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v3, v7

    move v6, v8

    move v5, v9

    move/from16 v8, v17

    move/from16 v12, v18

    move/from16 v11, v19

    move/from16 v13, v21

    :goto_378
    move-object/from16 v9, v24

    move-object/from16 v7, p6

    goto/16 :goto_1e

    :cond_37e
    move-object/from16 v10, p0

    move-object/from16 v13, p6

    move v2, v7

    :goto_383
    move/from16 v12, v18

    goto/16 :goto_2dc

    :cond_387
    move/from16 v21, v2

    move-wide/from16 v22, v4

    move-object/from16 v24, v9

    move/from16 v17, v10

    move v9, v14

    move/from16 v19, v18

    move/from16 v18, v12

    const/16 v0, 0x32

    if-ne v11, v0, :cond_3d4

    const/4 v13, 0x2

    if-ne v7, v13, :cond_3ce

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v5, v8

    move-wide/from16 v6, v22

    move-object/from16 v8, p6

    .line 4175
    invoke-direct/range {v0 .. v8}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->parseMapField(Ljava/lang/Object;[BIIIJLcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    move v8, v5

    if-eq v6, v3, :cond_3c8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v3, v6

    move v6, v8

    move v5, v9

    move/from16 v8, v17

    move/from16 v12, v18

    move/from16 v11, v19

    move/from16 v13, v21

    move-object/from16 v9, v24

    goto/16 :goto_1e

    :cond_3c8
    move-object/from16 v10, p0

    move-object/from16 v13, p6

    move v2, v6

    goto :goto_383

    :cond_3ce
    :goto_3ce
    move-object/from16 v10, p0

    move-object/from16 v13, p6

    move v2, v3

    goto :goto_383

    :cond_3d4
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v13, p6

    move v12, v8

    move/from16 v5, v21

    move v8, v6

    move v6, v9

    move v9, v11

    move-wide/from16 v10, v22

    .line 4183
    invoke-direct/range {v0 .. v13}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move-object v10, v0

    move v0, v5

    move v9, v6

    move v8, v12

    if-eq v7, v3, :cond_406

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v3, v7

    move v6, v8

    move v5, v9

    move-object v7, v13

    move/from16 v8, v17

    move/from16 v12, v18

    move/from16 v11, v19

    move-object/from16 v9, v24

    move v13, v0

    move-object v0, v10

    goto/16 :goto_1e

    :cond_406
    move v2, v7

    move/from16 v12, v18

    :goto_409
    if-ne v0, v15, :cond_41a

    if-eqz v15, :cond_41a

    move-object/from16 v6, p1

    move/from16 v7, p4

    move v13, v0

    move v8, v2

    :goto_413
    move/from16 v0, v17

    const v1, 0xfffff

    goto/16 :goto_465

    .line 4205
    :cond_41a
    iget-boolean v1, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_43a

    iget-object v1, v13, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;

    .line 4206
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v3

    if-eq v1, v3, :cond_43a

    .line 4207
    iget-object v5, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    iget-object v6, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object v7, v13

    invoke-static/range {v0 .. v7}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v6, v4

    move/from16 v7, p4

    :goto_438
    move v3, v2

    goto :goto_44c

    :cond_43a
    move-object/from16 v6, p1

    .line 4213
    invoke-static {v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    .line 4212
    invoke-static/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v7, v3

    goto :goto_438

    :goto_44c
    move-object/from16 v2, p2

    move v13, v0

    move-object v1, v6

    move v4, v7

    move v6, v8

    move v5, v9

    move-object v0, v10

    move/from16 v8, v17

    move/from16 v11, v19

    goto/16 :goto_378

    :cond_45a
    move-object v10, v0

    move-object v6, v1

    move v7, v4

    move/from16 v17, v8

    move-object/from16 v24, v9

    move/from16 v18, v12

    move v8, v3

    goto :goto_413

    :goto_465
    if-eq v0, v1, :cond_46d

    int-to-long v0, v0

    move-object/from16 v9, v24

    .line 4217
    invoke-virtual {v9, v6, v0, v1, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4220
    :cond_46d
    iget v0, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v1, 0x0

    move v9, v0

    move-object v3, v1

    :goto_472
    iget v0, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v9, v0, :cond_48a

    .line 4221
    iget-object v0, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v2, v0, v9

    iget-object v4, v10, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-object/from16 v5, p1

    move-object v1, v6

    move-object v0, v10

    .line 4222
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    add-int/lit8 v9, v9, 0x1

    goto :goto_472

    :cond_48a
    move-object v1, v6

    move-object v0, v10

    if-eqz v3, :cond_493

    .line 4230
    iget-object v0, v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 4231
    invoke-virtual {v0, v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_493
    if-nez v15, :cond_49d

    if-ne v8, v7, :cond_498

    goto :goto_4a1

    .line 4235
    :cond_498
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_49d
    if-gt v8, v7, :cond_4a2

    if-ne v13, v15, :cond_4a2

    :goto_4a1
    return v8

    .line 4239
    :cond_4a2
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_4a8
    .packed-switch 0x0
        :pswitch_2ba
        :pswitch_29e
        :pswitch_272
        :pswitch_272
        :pswitch_254
        :pswitch_220
        :pswitch_201
        :pswitch_1dc
        :pswitch_1ba
        :pswitch_170
        :pswitch_159
        :pswitch_254
        :pswitch_13d
        :pswitch_201
        :pswitch_220
        :pswitch_11f
        :pswitch_e1
        :pswitch_a9
    .end packed-switch
.end method

.method public writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 5

    .line 2070
    invoke-interface {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->fieldOrder()Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;->DESCENDING:Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_c

    .line 2071
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void

    .line 2073
    :cond_c
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSchema;->writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method
