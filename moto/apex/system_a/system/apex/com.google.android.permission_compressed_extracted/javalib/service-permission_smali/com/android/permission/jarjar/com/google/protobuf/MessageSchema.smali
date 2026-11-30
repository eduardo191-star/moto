.class final Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "MessageSchema.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/Schema;


# static fields
.field private static final EMPTY_INT_ARRAY:[I

.field private static final UNSAFE:Lsun/misc/Unsafe;


# instance fields
.field private final buffer:[I

.field private final checkInitializedCount:I

.field private final defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

.field private final extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

.field private final hasExtensions:Z

.field private final intArray:[I

.field private final listFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

.field private final lite:Z

.field private final mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

.field private final maxFieldNumber:I

.field private final minFieldNumber:I

.field private final newInstanceSchema:Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;

.field private final objects:[Ljava/lang/Object;

.field private final repeatedFieldOffsetStart:I

.field private final unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

.field private final useCachedSizeField:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 73
    new-array v0, v0, [I

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 93
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Z[IIILcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)V
    .registers 15

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    .line 195
    iput-object p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 196
    iput p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    .line 197
    iput p4, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    .line 199
    instance-of p1, p5, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    iput-boolean p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->lite:Z

    if-eqz p13, :cond_19

    .line 200
    invoke-virtual {p13, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->hasExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    iput-boolean p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    .line 201
    iput-boolean p6, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    .line 203
    iput-object p7, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    .line 204
    iput p8, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    .line 205
    iput p9, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    .line 207
    iput-object p10, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;

    .line 208
    iput-object p11, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

    .line 209
    iput-object p12, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 210
    iput-object p13, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    .line 211
    iput-object p5, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    .line 212
    iput-object p14, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    return-void
.end method

.method private arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 4

    .line 4752
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p1

    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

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

    .line 4727
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    return p0
.end method

.method private static checkMutable(Ljava/lang/Object;)V
    .registers 2

    .line 4705
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 4706
    :cond_7
    const-string v0, "Mutating immutable message: "

    invoke-static {v0, p0}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private decodeMapEntry([BIILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 3510
    invoke-static {p1, p2, p6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3511
    iget p1, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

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
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static doubleAt(Ljava/lang/Object;J)D
    .registers 3

    .line 4711
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    return-wide p0
.end method

.method private equals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 9

    .line 826
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 827
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 829
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_1b2

    return v4

    .line 946
    :pswitch_12
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 948
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 947
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v4

    :cond_27
    return v3

    .line 927
    :pswitch_28
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 926
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 924
    :pswitch_35
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 923
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 887
    :pswitch_42
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_57

    .line 889
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 888
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_57

    return v4

    :cond_57
    return v3

    .line 884
    :pswitch_58
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 885
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_6b

    return v4

    :cond_6b
    return v3

    .line 881
    :pswitch_6c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_7d

    .line 882
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_7d

    return v4

    :cond_7d
    return v3

    .line 878
    :pswitch_7e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_91

    .line 879
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_91

    return v4

    :cond_91
    return v3

    .line 875
    :pswitch_92
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_a3

    .line 876
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_a3

    return v4

    :cond_a3
    return v3

    .line 872
    :pswitch_a4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_b5

    .line 873
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_b5

    return v4

    :cond_b5
    return v3

    .line 869
    :pswitch_b6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_c7

    .line 870
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_c7

    return v4

    :cond_c7
    return v3

    .line 865
    :pswitch_c8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_dd

    .line 867
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 866
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_dd

    return v4

    :cond_dd
    return v3

    .line 861
    :pswitch_de
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_f3

    .line 863
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 862
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f3

    return v4

    :cond_f3
    return v3

    .line 857
    :pswitch_f4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_109

    .line 859
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 858
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_109

    return v4

    :cond_109
    return v3

    .line 854
    :pswitch_10a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_11b

    .line 855
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p1

    if-ne p0, p1, :cond_11b

    return v4

    :cond_11b
    return v3

    .line 851
    :pswitch_11c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_12d

    .line 852
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_12d

    return v4

    :cond_12d
    return v3

    .line 848
    :pswitch_12e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_141

    .line 849
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_141

    return v4

    :cond_141
    return v3

    .line 845
    :pswitch_142
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_153

    .line 846
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_153

    return v4

    :cond_153
    return v3

    .line 842
    :pswitch_154
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_167

    .line 843
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_167

    return v4

    :cond_167
    return v3

    .line 839
    :pswitch_168
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_17b

    .line 840
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_17b

    return v4

    :cond_17b
    return v3

    .line 835
    :pswitch_17c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_195

    .line 836
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    .line 837
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    if-ne p0, p1, :cond_195

    return v4

    :cond_195
    return v3

    .line 831
    :pswitch_196
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_1b1

    .line 832
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    .line 833
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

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

.method private filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 4428
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    .line 4429
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p4

    invoke-static {p4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide p4

    .line 4430
    invoke-static {p1, p4, p5}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_12

    return-object p3

    .line 4434
    :cond_12
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;

    return-object p3
.end method

.method private static floatAt(Ljava/lang/Object;J)F
    .registers 3

    .line 4715
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    return p0
.end method

.method private getEnumFieldVerifier(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;
    .registers 2

    .line 3923
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 2

    .line 3919
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    aget-object p0, p0, p1

    return-object p0
.end method

.method private getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;
    .registers 5

    .line 3908
    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    .line 3909
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aget-object v0, v0, p1

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    if-eqz v0, :cond_d

    return-object v0

    .line 3913
    :cond_d
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/Protobuf;->getInstance()Lcom/android/permission/jarjar/com/google/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    add-int/lit8 v2, p1, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 3914
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aput-object v0, p0, p1

    return-object v0
.end method

.method static getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 3425
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 3426
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_10

    .line 3427
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 3428
    iput-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    :cond_10
    return-object v0
.end method

.method private getUnknownFieldsSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .registers 3

    .line 2063
    invoke-virtual {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2064
    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private static intAt(Ljava/lang/Object;J)I
    .registers 3

    .line 4719
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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

    .line 4765
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    const-wide/32 v3, 0xfffff

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_e6

    .line 4768
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    .line 4769
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4770
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result p0

    const-wide/16 v2, 0x0

    packed-switch p0, :pswitch_data_f4

    .line 4815
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4813
    :pswitch_29
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_30

    return v5

    :cond_30
    return v4

    .line 4811
    :pswitch_31
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_3a

    return v5

    :cond_3a
    return v4

    .line 4809
    :pswitch_3b
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_42

    return v5

    :cond_42
    return v4

    .line 4807
    :pswitch_43
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_4c

    return v5

    :cond_4c
    return v4

    .line 4805
    :pswitch_4d
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_54

    return v5

    :cond_54
    return v4

    .line 4803
    :pswitch_55
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_5c

    return v5

    :cond_5c
    return v4

    .line 4801
    :pswitch_5d
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_64

    return v5

    :cond_64
    return v4

    .line 4799
    :pswitch_65
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_6f
    xor-int/2addr p0, v5

    return p0

    .line 4797
    :pswitch_71
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_78

    return v5

    :cond_78
    return v4

    .line 4788
    :pswitch_79
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4789
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_88

    .line 4790
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    goto :goto_6f

    .line 4791
    :cond_88
    instance-of p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    if-eqz p1, :cond_93

    .line 4792
    sget-object p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_6f

    .line 4794
    :cond_93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4786
    :pswitch_99
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    return p0

    .line 4784
    :pswitch_9e
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_a5

    return v5

    :cond_a5
    return v4

    .line 4782
    :pswitch_a6
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_af

    return v5

    :cond_af
    return v4

    .line 4780
    :pswitch_b0
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_b7

    return v5

    :cond_b7
    return v4

    .line 4778
    :pswitch_b8
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_c1

    return v5

    :cond_c1
    return v4

    .line 4776
    :pswitch_c2
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_cb

    return v5

    :cond_cb
    return v4

    .line 4774
    :pswitch_cc
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    if-eqz p0, :cond_d7

    return v5

    :cond_d7
    return v4

    .line 4772
    :pswitch_d8
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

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

    .line 4819
    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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

    .line 4758
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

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

.method private static isInitialized(Ljava/lang/Object;ILcom/android/permission/jarjar/com/google/protobuf/Schema;)Z
    .registers 5

    .line 4557
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4558
    invoke-interface {p2, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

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

    .line 4563
    invoke-static {p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 4564
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_12

    return v0

    .line 4568
    :cond_12
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    const/4 p2, 0x0

    move p3, p2

    .line 4569
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p3, v1, :cond_2c

    .line 4570
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 4571
    invoke-interface {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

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

    .line 4579
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-static {p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 4580
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p0, 0x1

    return p0

    .line 4583
    :cond_16
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p1

    .line 4584
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    const/4 p0, 0x0

    .line 4585
    throw p0
.end method

.method private static isMutable(Ljava/lang/Object;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 4695
    :cond_4
    instance-of v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_f

    .line 4696
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method private isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 6

    .line 4842
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4843
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    .line 4844
    invoke-static {p2, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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

    .line 4837
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4838
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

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

    .line 4723
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    return-wide p0
.end method

.method private mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 1387
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1391
    :cond_7
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1392
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 1394
    sget-object v2, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_52

    .line 1400
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p2

    .line 1401
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_39

    .line 1402
    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    .line 1404
    invoke-virtual {v2, p1, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_35

    .line 1407
    :cond_2b
    invoke-interface {p2}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 1408
    invoke-interface {p2, v4, v3}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1409
    invoke-virtual {v2, p1, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1411
    :goto_35
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1416
    :cond_39
    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1417
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4e

    .line 1418
    invoke-interface {p2}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1419
    invoke-interface {p2, p3, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1420
    invoke-virtual {v2, p1, v0, v1, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1423
    :cond_4e
    invoke-interface {p2, p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1396
    :cond_52
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 1397
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result p0

    .line 1396
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Source subfield "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1397
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is present but null: "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 10

    .line 1427
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v0

    .line 1428
    invoke-direct {p0, p2, v0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 1432
    :cond_b
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1433
    sget-object v3, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_56

    .line 1439
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p2

    .line 1440
    invoke-direct {p0, p1, v0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 1441
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 1443
    invoke-virtual {v3, p1, v1, v2, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_39

    .line 1446
    :cond_2f
    invoke-interface {p2}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1447
    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1448
    invoke-virtual {v3, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1450
    :goto_39
    invoke-direct {p0, p1, v0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1455
    :cond_3d
    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1456
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_52

    .line 1457
    invoke-interface {p2}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1458
    invoke-interface {p2, p3, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1459
    invoke-virtual {v3, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1462
    :cond_52
    invoke-interface {p2, p0, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1435
    :cond_56
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 1436
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result p0

    .line 1435
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Source subfield "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1436
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is present but null: "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 1204
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1205
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1206
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 1208
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v0

    packed-switch v0, :pswitch_data_164

    goto/16 :goto_162

    .line 1379
    :pswitch_15
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1373
    :pswitch_19
    invoke-direct {p0, p2, v3, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1374
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1375
    invoke-direct {p0, p1, v3, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1364
    :pswitch_2a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1357
    :pswitch_2e
    invoke-direct {p0, p2, v3, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1358
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1359
    invoke-direct {p0, p1, v3, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1346
    :pswitch_3f
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-static {p0, p1, p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->mergeMap(Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1343
    :pswitch_45
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

    invoke-interface {p0, p1, p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;->mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1309
    :pswitch_4b
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1303
    :pswitch_4f
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1304
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1305
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1297
    :pswitch_60
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1298
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1299
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1291
    :pswitch_71
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1292
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1293
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1285
    :pswitch_82
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1286
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1287
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1279
    :pswitch_93
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1280
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1281
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1273
    :pswitch_a4
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1274
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1275
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1267
    :pswitch_b5
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1268
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1269
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1264
    :pswitch_c6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1258
    :pswitch_ca
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1259
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1260
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1252
    :pswitch_db
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1253
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 1254
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1246
    :pswitch_ec
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1247
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1248
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1240
    :pswitch_fd
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1241
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1242
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1234
    :pswitch_10e
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1235
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1236
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1228
    :pswitch_11f
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1229
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1230
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1222
    :pswitch_130
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1223
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1224
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1216
    :pswitch_141
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1217
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 1218
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1210
    :pswitch_152
    invoke-direct {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1211
    invoke-static {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 1212
    invoke-direct {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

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

    .line 4251
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 4252
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 4255
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    if-nez p0, :cond_17

    .line 4256
    invoke-interface {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4260
    :cond_17
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p0, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4261
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4266
    :cond_24
    invoke-interface {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4268
    invoke-interface {v0, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method private mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 7

    .line 4279
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 4282
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p2

    if-nez p2, :cond_f

    .line 4283
    invoke-interface {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4287
    :cond_f
    sget-object p2, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4288
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4293
    :cond_24
    invoke-interface {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4295
    invoke-interface {v0, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method static newSchema(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;
    .registers 7

    .line 223
    instance-of p0, p1, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;

    if-eqz p0, :cond_b

    .line 224
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;

    invoke-static/range {p1 .. p6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newSchemaForRawMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    .line 233
    :cond_b
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-static/range {p1 .. p6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newSchemaForMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/StructuralMessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0
.end method

.method static newSchemaForMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/StructuralMessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;
    .registers 6

    const/4 p0, 0x0

    .line 629
    throw p0
.end method

.method static newSchemaForRawMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;
    .registers 38

    .line 250
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getStringInfo()Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    .line 254
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const v5, 0xd800

    if-lt v3, v5, :cond_1d

    const/4 v3, 0x1

    :goto_13
    add-int/lit8 v6, v3, 0x1

    .line 258
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_1e

    move v3, v6

    goto :goto_13

    :cond_1d
    const/4 v6, 0x1

    :cond_1e
    add-int/lit8 v3, v6, 0x1

    .line 266
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_3d

    and-int/lit16 v6, v6, 0x1fff

    const/16 v8, 0xd

    :goto_2a
    add-int/lit8 v9, v3, 0x1

    .line 270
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
    if-nez v6, :cond_4d

    .line 297
    sget-object v6, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move v8, v2

    move v9, v8

    move v10, v9

    move v11, v10

    move v12, v11

    move/from16 v16, v12

    move-object v15, v6

    move/from16 v6, v16

    goto/16 :goto_15a

    :cond_4d
    add-int/lit8 v6, v3, 0x1

    .line 300
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_6c

    and-int/lit16 v3, v3, 0x1fff

    const/16 v8, 0xd

    :goto_59
    add-int/lit8 v9, v6, 0x1

    .line 304
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_69

    and-int/lit16 v6, v6, 0x1fff

    shl-int/2addr v6, v8

    or-int/2addr v3, v6

    add-int/lit8 v8, v8, 0xd

    move v6, v9

    goto :goto_59

    :cond_69
    shl-int/2addr v6, v8

    or-int/2addr v3, v6

    move v6, v9

    :cond_6c
    add-int/lit8 v8, v6, 0x1

    .line 312
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_8b

    and-int/lit16 v6, v6, 0x1fff

    const/16 v9, 0xd

    :goto_78
    add-int/lit8 v10, v8, 0x1

    .line 316
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v5, :cond_88

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v9

    or-int/2addr v6, v8

    add-int/lit8 v9, v9, 0xd

    move v8, v10

    goto :goto_78

    :cond_88
    shl-int/2addr v8, v9

    or-int/2addr v6, v8

    move v8, v10

    :cond_8b
    add-int/lit8 v9, v8, 0x1

    .line 324
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v5, :cond_aa

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_97
    add-int/lit8 v11, v9, 0x1

    .line 328
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v5, :cond_a7

    and-int/lit16 v9, v9, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_97

    :cond_a7
    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    move v9, v11

    :cond_aa
    add-int/lit8 v10, v9, 0x1

    .line 336
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v5, :cond_c9

    and-int/lit16 v9, v9, 0x1fff

    const/16 v11, 0xd

    :goto_b6
    add-int/lit8 v12, v10, 0x1

    .line 340
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v5, :cond_c6

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_b6

    :cond_c6
    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    move v10, v12

    :cond_c9
    add-int/lit8 v11, v10, 0x1

    .line 348
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v5, :cond_e8

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_d5
    add-int/lit8 v13, v11, 0x1

    .line 352
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v5, :cond_e5

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_d5

    :cond_e5
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_e8
    add-int/lit8 v12, v11, 0x1

    .line 360
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v5, :cond_107

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_f4
    add-int/lit8 v14, v12, 0x1

    .line 364
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v5, :cond_104

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_f4

    :cond_104
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_107
    add-int/lit8 v13, v12, 0x1

    .line 372
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v5, :cond_126

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_113
    add-int/lit8 v15, v13, 0x1

    .line 376
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v5, :cond_123

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_113

    :cond_123
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_126
    add-int/lit8 v14, v13, 0x1

    .line 384
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v5, :cond_147

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_132
    add-int/lit8 v16, v14, 0x1

    .line 388
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v5, :cond_143

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_132

    :cond_143
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_147
    add-int v15, v13, v11

    add-int/2addr v15, v12

    .line 395
    new-array v12, v15, [I

    mul-int/lit8 v15, v3, 0x2

    add-int/2addr v15, v6

    move v6, v11

    move v11, v8

    move v8, v6

    move-object v6, v12

    move v12, v9

    move v9, v15

    move-object v15, v6

    move v6, v3

    move/from16 v16, v13

    move v3, v14

    .line 400
    :goto_15a
    sget-object v13, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 401
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getObjects()[Ljava/lang/Object;

    move-result-object v14

    .line 403
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/16 v17, 0x1

    mul-int/lit8 v4, v10, 0x3

    .line 404
    new-array v4, v4, [I

    mul-int/lit8 v10, v10, 0x2

    .line 405
    new-array v10, v10, [Ljava/lang/Object;

    add-int v8, v16, v8

    move/from16 v22, v8

    move/from16 v21, v16

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_17c
    if-ge v3, v1, :cond_3dd

    add-int/lit8 v23, v3, 0x1

    .line 416
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_1a4

    and-int/lit16 v3, v3, 0x1fff

    move/from16 v7, v23

    const/16 v23, 0xd

    :goto_18c
    add-int/lit8 v24, v7, 0x1

    .line 420
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v5, :cond_19e

    and-int/lit16 v7, v7, 0x1fff

    shl-int v7, v7, v23

    or-int/2addr v3, v7

    add-int/lit8 v23, v23, 0xd

    move/from16 v7, v24

    goto :goto_18c

    :cond_19e
    shl-int v7, v7, v23

    or-int/2addr v3, v7

    move/from16 v7, v24

    goto :goto_1a6

    :cond_1a4
    move/from16 v7, v23

    :goto_1a6
    add-int/lit8 v23, v7, 0x1

    .line 428
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v5, :cond_1d3

    and-int/lit16 v7, v7, 0x1fff

    move/from16 v5, v23

    const/16 v23, 0xd

    :goto_1b4
    add-int/lit8 v25, v5, 0x1

    .line 432
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move/from16 v26, v1

    const v1, 0xd800

    if-lt v5, v1, :cond_1cd

    and-int/lit16 v1, v5, 0x1fff

    shl-int v1, v1, v23

    or-int/2addr v7, v1

    add-int/lit8 v23, v23, 0xd

    move/from16 v5, v25

    move/from16 v1, v26

    goto :goto_1b4

    :cond_1cd
    shl-int v1, v5, v23

    or-int/2addr v7, v1

    move/from16 v1, v25

    goto :goto_1d7

    :cond_1d3
    move/from16 v26, v1

    move/from16 v1, v23

    :goto_1d7
    and-int/lit16 v5, v7, 0xff

    move/from16 v23, v3

    and-int/lit16 v3, v7, 0x400

    if-eqz v3, :cond_1e5

    add-int/lit8 v3, v19, 0x1

    .line 442
    aput v20, v15, v19

    move/from16 v19, v3

    :cond_1e5
    const/16 v3, 0x33

    move-object/from16 v28, v4

    if-lt v5, v3, :cond_294

    add-int/lit8 v3, v1, 0x1

    .line 451
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const v4, 0xd800

    if-lt v1, v4, :cond_214

    and-int/lit16 v1, v1, 0x1fff

    const/16 v30, 0xd

    :goto_1fa
    add-int/lit8 v31, v3, 0x1

    .line 455
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v4, :cond_20f

    and-int/lit16 v3, v3, 0x1fff

    shl-int v3, v3, v30

    or-int/2addr v1, v3

    add-int/lit8 v30, v30, 0xd

    move/from16 v3, v31

    const v4, 0xd800

    goto :goto_1fa

    :cond_20f
    shl-int v3, v3, v30

    or-int/2addr v1, v3

    move/from16 v3, v31

    :cond_214
    add-int/lit8 v4, v5, -0x33

    move/from16 v30, v1

    const/16 v1, 0x9

    if-eq v4, v1, :cond_243

    const/16 v1, 0x11

    if-ne v4, v1, :cond_221

    goto :goto_243

    :cond_221
    const/16 v1, 0xc

    if-ne v4, v1, :cond_250

    .line 470
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getSyntax()Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;

    move-result-object v1

    sget-object v4, Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;->PROTO2:Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;

    invoke-virtual {v1, v4}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_235

    and-int/lit16 v1, v7, 0x800

    if-eqz v1, :cond_250

    .line 472
    :cond_235
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v9, 0x1

    aget-object v9, v14, v9

    aput-object v9, v10, v1

    :goto_241
    move v9, v4

    goto :goto_250

    .line 466
    :cond_243
    :goto_243
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v9, 0x1

    aget-object v9, v14, v9

    aput-object v9, v10, v1

    goto :goto_241

    :cond_250
    :goto_250
    mul-int/lit8 v1, v30, 0x2

    .line 478
    aget-object v4, v14, v1

    move/from16 v25, v1

    .line 479
    instance-of v1, v4, Ljava/lang/reflect/Field;

    if-eqz v1, :cond_25e

    .line 480
    check-cast v4, Ljava/lang/reflect/Field;

    :goto_25c
    move v1, v3

    goto :goto_267

    .line 482
    :cond_25e
    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 487
    aput-object v4, v14, v25

    goto :goto_25c

    .line 490
    :goto_267
    invoke-virtual {v13, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    add-int/lit8 v4, v25, 0x1

    move/from16 v25, v1

    .line 494
    aget-object v1, v14, v4

    move/from16 v27, v3

    .line 495
    instance-of v3, v1, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_27b

    .line 496
    check-cast v1, Ljava/lang/reflect/Field;

    goto :goto_283

    .line 498
    :cond_27b
    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 499
    aput-object v1, v14, v4

    .line 502
    :goto_283
    invoke-virtual {v13, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v1, v3

    move-object/from16 v29, v0

    move v0, v1

    move/from16 v3, v27

    const/4 v1, 0x0

    move/from16 v27, v25

    move/from16 v25, v6

    goto/16 :goto_39b

    :cond_294
    add-int/lit8 v3, v9, 0x1

    .line 505
    aget-object v4, v14, v9

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    move/from16 v30, v3

    const/16 v3, 0x9

    if-eq v5, v3, :cond_2a8

    const/16 v3, 0x11

    if-ne v5, v3, :cond_2ac

    :cond_2a8
    move/from16 v25, v6

    goto/16 :goto_31f

    :cond_2ac
    const/16 v3, 0x1b

    if-eq v5, v3, :cond_2b4

    const/16 v3, 0x31

    if-ne v5, v3, :cond_2b7

    :cond_2b4
    move/from16 v25, v6

    goto :goto_312

    :cond_2b7
    const/16 v3, 0xc

    if-eq v5, v3, :cond_2f6

    const/16 v3, 0x1e

    if-eq v5, v3, :cond_2f6

    const/16 v3, 0x2c

    if-ne v5, v3, :cond_2c4

    goto :goto_2f6

    :cond_2c4
    const/16 v3, 0x32

    if-ne v5, v3, :cond_2f3

    add-int/lit8 v3, v21, 0x1

    .line 521
    aput v20, v15, v21

    .line 522
    div-int/lit8 v21, v20, 0x3

    mul-int/lit8 v21, v21, 0x2

    add-int/lit8 v25, v9, 0x2

    aget-object v27, v14, v30

    aput-object v27, v10, v21

    move/from16 v27, v3

    and-int/lit16 v3, v7, 0x800

    if-eqz v3, :cond_2ea

    add-int/lit8 v21, v21, 0x1

    add-int/lit8 v3, v9, 0x3

    .line 524
    aget-object v9, v14, v25

    aput-object v9, v10, v21

    move/from16 v25, v6

    move/from16 v21, v27

    move v6, v3

    goto :goto_32d

    :cond_2ea
    move/from16 v21, v25

    move/from16 v25, v6

    move/from16 v6, v21

    move/from16 v21, v27

    goto :goto_32d

    :cond_2f3
    move/from16 v25, v6

    goto :goto_32b

    .line 516
    :cond_2f6
    :goto_2f6
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getSyntax()Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;

    move-result-object v3

    move/from16 v25, v6

    sget-object v6, Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;->PROTO2:Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;

    if-eq v3, v6, :cond_304

    and-int/lit16 v3, v7, 0x800

    if-eqz v3, :cond_32b

    .line 518
    :cond_304
    div-int/lit8 v3, v20, 0x3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v9, v9, 0x2

    aget-object v6, v14, v30

    aput-object v6, v10, v3

    :goto_310
    move v6, v9

    goto :goto_32d

    .line 510
    :goto_312
    div-int/lit8 v3, v20, 0x3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v9, v9, 0x2

    aget-object v6, v14, v30

    aput-object v6, v10, v3

    goto :goto_310

    .line 507
    :goto_31f
    div-int/lit8 v3, v20, 0x3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v10, v3

    :cond_32b
    :goto_32b
    move/from16 v6, v30

    .line 528
    :goto_32d
    invoke-virtual {v13, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    and-int/lit16 v4, v7, 0x1000

    if-eqz v4, :cond_384

    const/16 v4, 0x11

    if-gt v5, v4, :cond_384

    add-int/lit8 v4, v1, 0x1

    .line 531
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const v9, 0xd800

    if-lt v1, v9, :cond_35f

    and-int/lit16 v1, v1, 0x1fff

    const/16 v24, 0xd

    :goto_349
    add-int/lit8 v27, v4, 0x1

    .line 535
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v9, :cond_35b

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v24

    or-int/2addr v1, v4

    add-int/lit8 v24, v24, 0xd

    move/from16 v4, v27

    goto :goto_349

    :cond_35b
    shl-int v4, v4, v24

    or-int/2addr v1, v4

    goto :goto_361

    :cond_35f
    move/from16 v27, v4

    :goto_361
    mul-int/lit8 v4, v25, 0x2

    .line 544
    div-int/lit8 v24, v1, 0x20

    add-int v4, v4, v24

    .line 545
    aget-object v9, v14, v4

    move-object/from16 v29, v0

    .line 546
    instance-of v0, v9, Ljava/lang/reflect/Field;

    if-eqz v0, :cond_373

    .line 547
    check-cast v9, Ljava/lang/reflect/Field;

    :goto_371
    move v4, v1

    goto :goto_37c

    .line 549
    :cond_373
    check-cast v9, Ljava/lang/String;

    invoke-static {v2, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 550
    aput-object v9, v14, v4

    goto :goto_371

    .line 553
    :goto_37c
    invoke-virtual {v13, v9}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    long-to-int v0, v0

    .line 554
    rem-int/lit8 v1, v4, 0x20

    goto :goto_38c

    :cond_384
    move-object/from16 v29, v0

    const v0, 0xfffff

    move/from16 v27, v1

    const/4 v1, 0x0

    :goto_38c
    const/16 v4, 0x12

    if-lt v5, v4, :cond_39a

    const/16 v4, 0x31

    if-gt v5, v4, :cond_39a

    add-int/lit8 v4, v22, 0x1

    .line 563
    aput v3, v15, v22

    move/from16 v22, v4

    :cond_39a
    move v9, v6

    :goto_39b
    add-int/lit8 v4, v20, 0x1

    .line 567
    aput v23, v28, v20

    add-int/lit8 v6, v20, 0x2

    move/from16 v23, v0

    and-int/lit16 v0, v7, 0x200

    if-eqz v0, :cond_3aa

    const/high16 v0, 0x20000000

    goto :goto_3ab

    :cond_3aa
    const/4 v0, 0x0

    :goto_3ab
    move/from16 v30, v0

    and-int/lit16 v0, v7, 0x100

    if-eqz v0, :cond_3b4

    const/high16 v0, 0x10000000

    goto :goto_3b5

    :cond_3b4
    const/4 v0, 0x0

    :goto_3b5
    or-int v0, v30, v0

    and-int/lit16 v7, v7, 0x800

    if-eqz v7, :cond_3be

    const/high16 v7, -0x80000000

    goto :goto_3bf

    :cond_3be
    const/4 v7, 0x0

    :goto_3bf
    or-int/2addr v0, v7

    shl-int/lit8 v5, v5, 0x14

    or-int/2addr v0, v5

    or-int/2addr v0, v3

    .line 573
    aput v0, v28, v4

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v0, v1, 0x14

    or-int v0, v0, v23

    .line 576
    aput v0, v28, v6

    move/from16 v6, v25

    move/from16 v1, v26

    move/from16 v3, v27

    move-object/from16 v4, v28

    move-object/from16 v0, v29

    const v5, 0xd800

    goto/16 :goto_17c

    :cond_3dd
    move-object/from16 v28, v4

    .line 579
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    .line 584
    invoke-virtual/range {p0 .. p0}, Lcom/android/permission/jarjar/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object v13

    const/4 v14, 0x0

    move-object/from16 v18, p1

    move-object/from16 v19, p2

    move-object/from16 v20, p3

    move-object/from16 v21, p4

    move-object/from16 v22, p5

    move/from16 v17, v8

    move-object/from16 v9, v28

    move-object v8, v0

    invoke-direct/range {v8 .. v22}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Z[IIILcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)V

    return-object v8
.end method

.method private numberAt(I)I
    .registers 2

    .line 4657
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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

    .line 4747
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static oneofDoubleAt(Ljava/lang/Object;J)D
    .registers 3

    .line 4731
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method private static oneofFloatAt(Ljava/lang/Object;J)F
    .registers 3

    .line 4735
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static oneofIntAt(Ljava/lang/Object;J)I
    .registers 3

    .line 4739
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static oneofLongAt(Ljava/lang/Object;J)J
    .registers 3

    .line 4743
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private parseMapField(Ljava/lang/Object;[BIIIJLcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13

    .line 3735
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3736
    invoke-direct {p0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p5

    .line 3737
    invoke-virtual {v0, p1, p6, p7}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 3738
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 3740
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 3741
    iget-object v3, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3742
    invoke-virtual {v0, p1, p6, p7, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v1, v2

    .line 3744
    :cond_21
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    .line 3748
    invoke-interface {p1, p5}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    .line 3749
    invoke-interface {p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p7

    const/4 p6, 0x0

    move p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p0

    .line 3744
    invoke-direct/range {p2 .. p8}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->decodeMapEntry([BIILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method private parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p6

    move/from16 v2, p7

    move-wide/from16 v3, p10

    move/from16 v10, p12

    .line 3767
    sget-object v5, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3768
    iget-object v6, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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

    .line 3887
    invoke-direct {v0, v1, v9, v10}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    and-int/lit8 v3, p5, -0x8

    or-int/lit8 v7, v3, 0x4

    .line 3892
    invoke-direct {v0, v10}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v8, p13

    .line 3890
    invoke-static/range {v2 .. v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3898
    invoke-direct {v0, v1, v9, v10, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v3

    :pswitch_42
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_5f

    .line 3880
    invoke-static {v11, v8, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3881
    iget-wide v10, v13, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3882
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

    .line 3873
    invoke-static {v11, v8, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3874
    iget v2, v13, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3875
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_7f
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_5f

    .line 3859
    invoke-static {v11, v8, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3860
    iget v8, v13, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3861
    invoke-direct {v0, v10}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 3863
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v1, v3, v4, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3864
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v2

    :pswitch_9b
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_5f

    .line 3852
    invoke-static {v11, v8, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3853
    iget-object v2, v13, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3854
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_b0
    move-object/from16 v11, p2

    move/from16 v8, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_5f

    .line 3843
    invoke-direct {v0, v1, v9, v10}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3846
    invoke-direct {v0, v10}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move/from16 v6, p4

    move v5, v8

    move-object v4, v11

    move-object v7, v13

    .line 3845
    invoke-static/range {v2 .. v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3847
    invoke-direct {v0, v1, v9, v10, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v3

    :pswitch_cd
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-ne v2, v12, :cond_1b4

    .line 3825
    invoke-static {v10, v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3826
    iget v2, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-nez v2, :cond_e3

    .line 3828
    const-string v2, ""

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_102

    :cond_e3
    const/high16 v8, 0x20000000

    and-int v8, p8, v8

    if-eqz v8, :cond_f7

    add-int v8, v0, v2

    .line 3831
    invoke-static {v10, v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v8

    if-eqz v8, :cond_f2

    goto :goto_f7

    .line 3832
    :cond_f2
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 3834
    :cond_f7
    :goto_f7
    new-instance v8, Ljava/lang/String;

    sget-object v11, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v10, v0, v2, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 3835
    invoke-virtual {v5, v1, v3, v4, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v0, v2

    .line 3838
    :goto_102
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_106
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3818
    invoke-static {v10, v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3819
    iget-wide v12, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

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

    .line 3820
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_127
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v8, :cond_1b4

    .line 3811
    invoke-static/range {p2 .. p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    .line 3813
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_13e
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v11, :cond_1b4

    .line 3803
    invoke-static/range {p2 .. p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    .line 3805
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_155
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3795
    invoke-static {v10, v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3796
    iget v2, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3797
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_16e
    move-object/from16 v10, p2

    move/from16 v0, p3

    move-object/from16 v8, p13

    if-nez v2, :cond_1b4

    .line 3787
    invoke-static {v10, v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3788
    iget-wide v10, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3789
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_187
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v8, :cond_1b4

    .line 3779
    invoke-static/range {p2 .. p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    .line 3781
    invoke-virtual {v5, v1, v6, v7, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_19e
    move-object/from16 v10, p2

    move/from16 v0, p3

    if-ne v2, v11, :cond_1b4

    .line 3772
    invoke-static/range {p2 .. p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v5, v1, v3, v4, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    .line 3774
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

.method private parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 23

    move/from16 v1, p8

    move-wide/from16 v2, p12

    .line 3576
    sget-object v4, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 3577
    invoke-interface {v5}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v6

    const/4 v7, 0x2

    if-nez v6, :cond_1f

    .line 3578
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    mul-int/2addr v6, v7

    .line 3579
    invoke-interface {v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v5

    .line 3580
    invoke-virtual {v4, p1, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1f
    move-object v6, v5

    const/4 v2, 0x1

    const/4 v3, 0x5

    packed-switch p11, :pswitch_data_1a8

    goto/16 :goto_1a6

    :pswitch_27
    const/4 p1, 0x3

    if-ne p7, p1, :cond_1a6

    .line 3711
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3710
    invoke-static/range {p6 .. p12}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeGroupList(Lcom/android/permission/jarjar/com/google/protobuf/Schema;I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_3f
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_48

    .line 3702
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedSInt64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_48
    if-nez p7, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3704
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeSInt64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_59
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_62

    .line 3694
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedSInt32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_62
    if-nez p7, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3696
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeSInt32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_73
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_7c

    .line 3677
    invoke-static {p2, p3, v6, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    goto :goto_87

    :cond_7c
    if-nez p7, :cond_1a6

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v7, v2

    move v2, p5

    .line 3679
    invoke-static/range {v2 .. v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3687
    :goto_87
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;

    const/4 p3, 0x0

    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    const/4 p4, 0x0

    move-object/from16 p12, p0

    move-object p7, p1

    move-object/from16 p11, p3

    move-object/from16 p10, p4

    move/from16 p8, p6

    move-object/from16 p9, v6

    .line 3683
    invoke-static/range {p7 .. p12}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    return p2

    :pswitch_9d
    if-ne p7, v7, :cond_1a6

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3671
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytesList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_ae
    if-ne p7, v7, :cond_1a6

    .line 3660
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3659
    invoke-static/range {p6 .. p12}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/permission/jarjar/com/google/protobuf/Schema;I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_c5
    if-ne p7, v7, :cond_1a6

    const-wide/32 p0, 0x20000000

    and-long p0, p9, p0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_e1

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3650
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_e1
    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3652
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringListRequireUtf8(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_f0
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_f9

    .line 3642
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedBoolList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_f9
    if-nez p7, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3644
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeBoolList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_10a
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_113

    .line 3634
    invoke-static {p2, p3, v6, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFixed32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_113
    if-ne p7, v3, :cond_1a6

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, v2

    move-object/from16 p10, v6

    .line 3636
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_124
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_12d

    .line 3624
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFixed64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_12d
    if-ne p7, v2, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3626
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_13e
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_147

    .line 3614
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_147
    if-nez p7, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3616
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_158
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_161

    .line 3604
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedVarint64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_161
    if-nez p7, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3606
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_172
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_17b

    .line 3594
    invoke-static {p2, p3, v6, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedFloatList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_17b
    if-ne p7, v3, :cond_1a6

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, v2

    move-object/from16 p10, v6

    .line 3596
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloatList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_18c
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_195

    .line 3586
    invoke-static {p2, p3, v6, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodePackedDoubleList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_195
    if-ne p7, v2, :cond_1a6

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3588
    invoke-static/range {p6 .. p11}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDoubleList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_1a6
    :goto_1a6
    return p3

    nop

    :pswitch_data_1a8
    .packed-switch 0x12
        :pswitch_18c
        :pswitch_172
        :pswitch_158
        :pswitch_158
        :pswitch_13e
        :pswitch_124
        :pswitch_10a
        :pswitch_f0
        :pswitch_c5
        :pswitch_ae
        :pswitch_9d
        :pswitch_13e
        :pswitch_73
        :pswitch_10a
        :pswitch_124
        :pswitch_59
        :pswitch_3f
        :pswitch_18c
        :pswitch_172
        :pswitch_158
        :pswitch_158
        :pswitch_13e
        :pswitch_124
        :pswitch_10a
        :pswitch_f0
        :pswitch_13e
        :pswitch_73
        :pswitch_10a
        :pswitch_124
        :pswitch_59
        :pswitch_3f
        :pswitch_27
    .end packed-switch
.end method

.method private positionForFieldNumber(I)I
    .registers 3

    .line 4853
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_e

    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_e

    const/4 v0, 0x0

    .line 4854
    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_e
    const/4 p0, -0x1

    return p0
.end method

.method private positionForFieldNumber(II)I
    .registers 4

    .line 4860
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_d

    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_d

    .line 4861
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method private presenceMaskAndOffsetAt(I)I
    .registers 2

    .line 4665
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x2

    aget p0, p0, p1

    return p0
.end method

.method private static reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8

    .line 598
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception v0

    .line 602
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 603
    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1e

    aget-object v4, v1, v3

    .line 604
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    return-object v4

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 611
    :cond_1e
    new-instance v2, Ljava/lang/RuntimeException;

    .line 615
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 617
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 611
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Field "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private setFieldPresent(Ljava/lang/Object;I)V
    .registers 7

    .line 4824
    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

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

    .line 4833
    invoke-static {p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    or-int/2addr p0, p2

    .line 4830
    invoke-static {p1, v0, v1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private setOneofPresent(Ljava/lang/Object;II)V
    .registers 6

    .line 4848
    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4849
    invoke-static {p1, v0, v1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private slowPositionForFieldNumber(II)I
    .registers 7

    .line 4867
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    :goto_7
    if-gt p2, v0, :cond_20

    add-int v1, v0, p2

    ushr-int/lit8 v1, v1, 0x1

    mul-int/lit8 v2, v1, 0x3

    .line 4872
    invoke-direct {p0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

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

    .line 4274
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4275
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void
.end method

.method private storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8

    .line 4301
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4302
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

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

    .line 4661
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x1

    aget p0, p0, p1

    return p0
.end method

.method private writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    .line 2083
    iget-boolean v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_22

    .line 2084
    iget-object v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object v2

    .line 2085
    invoke-virtual {v2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22

    .line 2086
    invoke-virtual {v2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2087
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    move-object v8, v2

    goto :goto_24

    :cond_22
    const/4 v3, 0x0

    const/4 v8, 0x0

    .line 2093
    :goto_24
    iget-object v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v9, v2

    .line 2094
    sget-object v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const v11, 0xfffff

    move v4, v11

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_2f
    if-ge v2, v9, :cond_4e4

    .line 2096
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v13

    .line 2097
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v14

    .line 2098
    invoke-static {v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v15

    const/16 v7, 0x11

    if-gt v15, v7, :cond_64

    .line 2102
    iget-object v7, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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

    .line 2114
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

    .line 2121
    iget-object v12, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v12, v7}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v12

    if-gt v12, v14, :cond_88

    .line 2122
    iget-object v12, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v12, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/permission/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2123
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

    .line 2125
    :cond_88
    invoke-static {v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v12

    packed-switch v15, :pswitch_data_502

    :cond_8f
    :goto_8f
    const/4 v15, 0x0

    goto/16 :goto_4dd

    .line 2465
    :pswitch_92
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2467
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    .line 2466
    invoke-interface {v6, v14, v5, v12}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto :goto_8f

    .line 2460
    :pswitch_a4
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2461
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto :goto_8f

    .line 2455
    :pswitch_b2
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2456
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto :goto_8f

    .line 2450
    :pswitch_c0
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2451
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto :goto_8f

    .line 2445
    :pswitch_ce
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2446
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto :goto_8f

    .line 2440
    :pswitch_dc
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2441
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto :goto_8f

    .line 2435
    :pswitch_ea
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2436
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto :goto_8f

    .line 2430
    :pswitch_f8
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2431
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    goto :goto_8f

    .line 2424
    :pswitch_108
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2425
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 2426
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    invoke-interface {v6, v14, v5, v12}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2419
    :pswitch_11b
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2420
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v14, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2414
    :pswitch_12a
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2415
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_8f

    .line 2409
    :pswitch_139
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2410
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_8f

    .line 2404
    :pswitch_148
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2405
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_8f

    .line 2399
    :pswitch_157
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2400
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_8f

    .line 2394
    :pswitch_166
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2395
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_8f

    .line 2389
    :pswitch_175
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2390
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_8f

    .line 2384
    :pswitch_184
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2385
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v5

    invoke-interface {v6, v14, v5}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_8f

    .line 2379
    :pswitch_193
    invoke-direct {v0, v1, v14, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 2380
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_8f

    .line 2376
    :pswitch_1a2
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v6, v14, v5, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeMapHelper(Lcom/android/permission/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_8f

    .line 2369
    :pswitch_1ab
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2370
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2372
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v13

    .line 2368
    invoke-static {v5, v12, v6, v13}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2365
    :pswitch_1be
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    move/from16 v14, v16

    .line 2364
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1cf
    move/from16 v14, v16

    .line 2361
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2360
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1e0
    move/from16 v14, v16

    .line 2357
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2356
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_1f1
    move/from16 v14, v16

    .line 2353
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2352
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_202
    move/from16 v14, v16

    .line 2349
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2348
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_213
    move/from16 v14, v16

    .line 2345
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2344
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_224
    move/from16 v14, v16

    .line 2341
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2340
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_235
    move/from16 v14, v16

    .line 2336
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2335
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_246
    move/from16 v14, v16

    .line 2332
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2331
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_257
    move/from16 v14, v16

    .line 2328
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2327
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_268
    move/from16 v14, v16

    .line 2324
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2323
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_279
    move/from16 v14, v16

    .line 2320
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2319
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_28a
    move/from16 v14, v16

    .line 2316
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2315
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    :pswitch_29b
    move/from16 v14, v16

    .line 2312
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2311
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_8f

    .line 2307
    :pswitch_2ac
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    .line 2306
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    :goto_2ba
    move v15, v14

    goto/16 :goto_4dd

    :pswitch_2bd
    const/4 v14, 0x0

    .line 2303
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2302
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2cc
    const/4 v14, 0x0

    .line 2299
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2298
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2db
    const/4 v14, 0x0

    .line 2295
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2294
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2ea
    const/4 v14, 0x0

    .line 2291
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2290
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    :pswitch_2f9
    const/4 v14, 0x0

    .line 2287
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2286
    invoke-static {v5, v12, v6, v14}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto :goto_2ba

    .line 2283
    :pswitch_308
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2282
    invoke-static {v5, v12, v6}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2276
    :pswitch_317
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2277
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2279
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v13

    .line 2275
    invoke-static {v5, v12, v6, v13}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_8f

    .line 2272
    :pswitch_32a
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2271
    invoke-static {v5, v12, v6}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_8f

    .line 2268
    :pswitch_339
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v15, 0x0

    .line 2267
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_349
    const/4 v15, 0x0

    .line 2264
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2263
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_359
    const/4 v15, 0x0

    .line 2260
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2259
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_369
    const/4 v15, 0x0

    .line 2256
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2255
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_379
    const/4 v15, 0x0

    .line 2252
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2251
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_389
    const/4 v15, 0x0

    .line 2248
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2247
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_399
    const/4 v15, 0x0

    .line 2244
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2243
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_3a9
    const/4 v15, 0x0

    .line 2240
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2239
    invoke-static {v5, v12, v6, v15}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_4dd

    :pswitch_3b9
    const/4 v15, 0x0

    .line 2232
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2235
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    .line 2234
    invoke-interface {v6, v14, v5, v12}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_4dd

    :pswitch_3cd
    const/4 v15, 0x0

    .line 2226
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2228
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    :cond_3db
    :goto_3db
    move-object/from16 v0, p0

    goto/16 :goto_4dd

    :pswitch_3df
    const/4 v15, 0x0

    .line 2220
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2222
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto :goto_3db

    :pswitch_3ee
    const/4 v15, 0x0

    .line 2214
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2216
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto :goto_3db

    :pswitch_3fd
    const/4 v15, 0x0

    .line 2208
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2210
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto :goto_3db

    :pswitch_40c
    const/4 v15, 0x0

    .line 2202
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2204
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto :goto_3db

    :pswitch_41b
    const/4 v15, 0x0

    .line 2196
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2198
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto :goto_3db

    :pswitch_42a
    const/4 v15, 0x0

    .line 2190
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2192
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    goto :goto_3db

    :pswitch_43b
    const/4 v15, 0x0

    .line 2183
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2185
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 2186
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v12

    invoke-interface {v6, v14, v5, v12}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_4dd

    :pswitch_44f
    const/4 v15, 0x0

    .line 2177
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2179
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v14, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_4dd

    :pswitch_45f
    const/4 v15, 0x0

    .line 2171
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2173
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_3db

    :pswitch_46f
    const/4 v15, 0x0

    .line 2165
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2167
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_3db

    :pswitch_47f
    const/4 v15, 0x0

    .line 2159
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2161
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_3db

    :pswitch_48f
    const/4 v15, 0x0

    .line 2153
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2155
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_3db

    :pswitch_49f
    const/4 v15, 0x0

    .line 2147
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2149
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_3db

    :pswitch_4af
    const/4 v15, 0x0

    .line 2141
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2143
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_3db

    :pswitch_4bf
    const/4 v15, 0x0

    .line 2135
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_3db

    .line 2137
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v0

    invoke-interface {v6, v14, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_3db

    :pswitch_4cf
    const/4 v15, 0x0

    .line 2129
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_4dd

    .line 2131
    invoke-static {v1, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v12

    invoke-interface {v6, v14, v12, v13}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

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

    .line 2476
    iget-object v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v6, v3}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/permission/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2477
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

    .line 2479
    :cond_4fb
    iget-object v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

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

.method private writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 13

    .line 2484
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    .line 2488
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 2489
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 2490
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21

    .line 2491
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2492
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_23

    :cond_21
    move-object v0, v1

    move-object v2, v0

    .line 2496
    :goto_23
    iget-object v3, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x3

    :goto_28
    if-ltz v3, :cond_50c

    .line 2497
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v4

    .line 2498
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    :goto_32
    if-eqz v2, :cond_50

    .line 2501
    iget-object v6, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v6

    if-le v6, v5, :cond_50

    .line 2502
    iget-object v6, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, p2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/permission/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2503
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

    .line 2506
    :cond_50
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v6, :pswitch_data_524

    goto/16 :goto_508

    .line 2915
    :pswitch_5b
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2918
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2919
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2916
    invoke-interface {p2, v5, v4, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2910
    :pswitch_72
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2911
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_508

    .line 2905
    :pswitch_85
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2906
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_508

    .line 2900
    :pswitch_98
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2901
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_508

    .line 2895
    :pswitch_ab
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2896
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_508

    .line 2890
    :pswitch_be
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2891
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_508

    .line 2885
    :pswitch_d1
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2886
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_508

    .line 2879
    :pswitch_e4
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2881
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    .line 2880
    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    goto/16 :goto_508

    .line 2873
    :pswitch_f9
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2874
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2875
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v4, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2868
    :pswitch_110
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2869
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, v5, v4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_508

    .line 2863
    :pswitch_123
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2864
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_508

    .line 2858
    :pswitch_136
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2859
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_508

    .line 2853
    :pswitch_149
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2854
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_508

    .line 2848
    :pswitch_15c
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2849
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_508

    .line 2843
    :pswitch_16f
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2844
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_508

    .line 2838
    :pswitch_182
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2839
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_508

    .line 2833
    :pswitch_195
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2834
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_508

    .line 2828
    :pswitch_1a8
    invoke-direct {p0, p1, v5, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2829
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_508

    .line 2825
    :pswitch_1bb
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, p2, v5, v4, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeMapHelper(Lcom/android/permission/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_508

    .line 2819
    :pswitch_1c8
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2821
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2817
    invoke-static {v5, v4, p2, v6}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2812
    :pswitch_1db
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2810
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2805
    :pswitch_1ea
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2803
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2798
    :pswitch_1f9
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2796
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2791
    :pswitch_208
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2789
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2784
    :pswitch_217
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2782
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2777
    :pswitch_226
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2775
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2770
    :pswitch_235
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2768
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2762
    :pswitch_244
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2760
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2755
    :pswitch_253
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2753
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2748
    :pswitch_262
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2746
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2741
    :pswitch_271
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2739
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2734
    :pswitch_280
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2732
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2727
    :pswitch_28f
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2725
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2720
    :pswitch_29e
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2718
    invoke-static {v5, v4, p2, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2713
    :pswitch_2ad
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2711
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2706
    :pswitch_2bc
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2704
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2699
    :pswitch_2cb
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2697
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2692
    :pswitch_2da
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2690
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2685
    :pswitch_2e9
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2683
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2678
    :pswitch_2f8
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2676
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2672
    :pswitch_307
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2670
    invoke-static {v5, v4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_508

    .line 2665
    :pswitch_316
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2667
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2663
    invoke-static {v5, v4, p2, v6}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2660
    :pswitch_329
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2659
    invoke-static {v5, v4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_508

    .line 2654
    :pswitch_338
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2652
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2647
    :pswitch_347
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2645
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2640
    :pswitch_356
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2638
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2633
    :pswitch_365
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2631
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2626
    :pswitch_374
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2624
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2619
    :pswitch_383
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2617
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2612
    :pswitch_392
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2610
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2605
    :pswitch_3a1
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2603
    invoke-static {v5, v4, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V

    goto/16 :goto_508

    .line 2595
    :pswitch_3b0
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2598
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2599
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    .line 2596
    invoke-interface {p2, v5, v4, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2590
    :pswitch_3c7
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2591
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_508

    .line 2585
    :pswitch_3da
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2586
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_508

    .line 2580
    :pswitch_3ed
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2581
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_508

    .line 2575
    :pswitch_400
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2576
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_508

    .line 2570
    :pswitch_413
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2571
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_508

    .line 2565
    :pswitch_426
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2566
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_508

    .line 2559
    :pswitch_439
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2561
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    .line 2560
    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    goto/16 :goto_508

    .line 2553
    :pswitch_44e
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2554
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 2555
    invoke-direct {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v4, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    goto/16 :goto_508

    .line 2548
    :pswitch_465
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2549
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, v5, v4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    goto/16 :goto_508

    .line 2543
    :pswitch_478
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2544
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_508

    .line 2538
    :pswitch_48b
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2539
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed32(II)V

    goto :goto_508

    .line 2533
    :pswitch_49d
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2534
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto :goto_508

    .line 2528
    :pswitch_4af
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2529
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt32(II)V

    goto :goto_508

    .line 2523
    :pswitch_4c1
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2524
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto :goto_508

    .line 2518
    :pswitch_4d3
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2519
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto :goto_508

    .line 2513
    :pswitch_4e5
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2514
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v4

    invoke-interface {p2, v5, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFloat(IF)V

    goto :goto_508

    .line 2508
    :pswitch_4f7
    invoke-direct {p0, p1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v6

    if-eqz v6, :cond_508

    .line 2509
    invoke-static {v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeDouble(ID)V

    :cond_508
    :goto_508
    add-int/lit8 v3, v3, -0x3

    goto/16 :goto_28

    :cond_50c
    :goto_50c
    if-eqz v2, :cond_523

    .line 2927
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p1, p2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/android/permission/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2928
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_521

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    move-object v2, p1

    goto :goto_50c

    :cond_521
    move-object v2, v1

    goto :goto_50c

    :cond_523
    return-void

    :pswitch_data_524
    .packed-switch 0x0
        :pswitch_4f7
        :pswitch_4e5
        :pswitch_4d3
        :pswitch_4c1
        :pswitch_4af
        :pswitch_49d
        :pswitch_48b
        :pswitch_478
        :pswitch_465
        :pswitch_44e
        :pswitch_439
        :pswitch_426
        :pswitch_413
        :pswitch_400
        :pswitch_3ed
        :pswitch_3da
        :pswitch_3c7
        :pswitch_3b0
        :pswitch_3a1
        :pswitch_392
        :pswitch_383
        :pswitch_374
        :pswitch_365
        :pswitch_356
        :pswitch_347
        :pswitch_338
        :pswitch_329
        :pswitch_316
        :pswitch_307
        :pswitch_2f8
        :pswitch_2e9
        :pswitch_2da
        :pswitch_2cb
        :pswitch_2bc
        :pswitch_2ad
        :pswitch_29e
        :pswitch_28f
        :pswitch_280
        :pswitch_271
        :pswitch_262
        :pswitch_253
        :pswitch_244
        :pswitch_235
        :pswitch_226
        :pswitch_217
        :pswitch_208
        :pswitch_1f9
        :pswitch_1ea
        :pswitch_1db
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

.method private writeMapHelper(Lcom/android/permission/jarjar/com/google/protobuf/Writer;ILjava/lang/Object;I)V
    .registers 6

    if-eqz p3, :cond_15

    .line 2936
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    .line 2938
    invoke-direct {p0, p4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p4

    invoke-interface {v0, p4}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;

    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    .line 2939
    invoke-interface {p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const/4 p3, 0x0

    .line 2936
    invoke-interface {p1, p2, p3, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMap(ILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    :cond_15
    return-void
.end method

.method private writeString(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 4602
    instance-of p0, p2, Ljava/lang/String;

    if-eqz p0, :cond_a

    .line 4603
    check-cast p2, Ljava/lang/String;

    invoke-interface {p3, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    return-void

    .line 4605
    :cond_a
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-interface {p3, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method private writeUnknownInMessageTo(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 2945
    invoke-virtual {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->writeTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    .line 804
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_11

    .line 806
    invoke-direct {p0, p1, p2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->equals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v2, v2, 0x3

    goto :goto_5

    .line 811
    :cond_11
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 812
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 813
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    return v1

    .line 817
    :cond_24
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_39

    .line 818
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p1

    .line 819
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 820
    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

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

    .line 1470
    sget-object v6, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const/4 v7, 0x0

    const v8, 0xfffff

    move v2, v7

    move v4, v2

    move v9, v4

    move v3, v8

    .line 1473
    :goto_e
    iget-object v5, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v5, v5

    if-ge v2, v5, :cond_55b

    .line 1474
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5

    .line 1475
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v10

    .line 1476
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v11

    .line 1479
    iget-object v12, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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

    .line 1491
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

    .line 1497
    :goto_42
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    .line 1500
    sget-object v5, Lcom/android/permission/jarjar/com/google/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/android/permission/jarjar/com/google/protobuf/FieldType;

    .line 1499
    invoke-virtual {v5}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType;->id()I

    move-result v5

    if-lt v10, v5, :cond_57

    sget-object v5, Lcom/android/permission/jarjar/com/google/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/android/permission/jarjar/com/google/protobuf/FieldType;

    .line 1500
    invoke-virtual {v5}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType;->id()I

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

    .line 2039
    :pswitch_60
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2043
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    .line 2044
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 2041
    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeGroupSize(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    :goto_74
    add-int v9, v16, v5

    goto/16 :goto_554

    .line 2034
    :pswitch_78
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2035
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v5

    goto :goto_74

    .line 2029
    :pswitch_87
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2030
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v5

    goto :goto_74

    .line 2024
    :pswitch_96
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2025
    invoke-static {v11, v14, v15}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v5

    goto :goto_74

    .line 2019
    :pswitch_a1
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2020
    invoke-static {v11, v7}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v5

    goto :goto_74

    .line 2014
    :pswitch_ac
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2015
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v5

    goto :goto_74

    .line 2009
    :pswitch_bb
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2010
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v5

    goto :goto_74

    .line 2002
    :pswitch_ca
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 2005
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    .line 2004
    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result v5

    goto :goto_74

    .line 1996
    :pswitch_db
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1997
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1998
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto :goto_74

    .line 1986
    :pswitch_ee
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1987
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1988
    instance-of v8, v5, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    if-eqz v8, :cond_104

    .line 1989
    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result v5

    goto/16 :goto_74

    .line 1991
    :cond_104
    check-cast v5, Ljava/lang/String;

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v5

    goto/16 :goto_74

    .line 1981
    :pswitch_10c
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    const/4 v5, 0x1

    .line 1982
    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v5

    goto/16 :goto_74

    .line 1976
    :pswitch_119
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1977
    invoke-static {v11, v7}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v5

    goto/16 :goto_74

    .line 1971
    :pswitch_125
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1972
    invoke-static {v11, v14, v15}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1966
    :pswitch_131
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1967
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v5

    goto/16 :goto_74

    .line 1961
    :pswitch_141
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1962
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1956
    :pswitch_151
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1957
    invoke-static {v1, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v5

    goto/16 :goto_74

    .line 1951
    :pswitch_161
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v8

    if-eqz v8, :cond_552

    .line 1952
    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v5

    goto/16 :goto_74

    .line 1946
    :pswitch_16d
    invoke-direct {v0, v1, v11, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_552

    const-wide/16 v8, 0x0

    .line 1947
    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v5

    goto/16 :goto_74

    .line 1941
    :pswitch_17b
    iget-object v5, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    .line 1943
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v9

    .line 1942
    invoke-interface {v5, v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    goto/16 :goto_74

    .line 1936
    :pswitch_18b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1937
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1934
    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    .line 1920
    :pswitch_19b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1919
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1922
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1af

    int-to-long v8, v13

    .line 1923
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1926
    :cond_1af
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1927
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    :goto_1b7
    add-int/2addr v8, v9

    add-int/2addr v8, v5

    add-int v9, v16, v8

    goto/16 :goto_554

    .line 1904
    :pswitch_1bd
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1903
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1906
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1d1

    int-to-long v8, v13

    .line 1907
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1910
    :cond_1d1
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1911
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1888
    :pswitch_1da
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1887
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1890
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_1ee

    int-to-long v8, v13

    .line 1891
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1894
    :cond_1ee
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1895
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1872
    :pswitch_1f7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1871
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1874
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_20b

    int-to-long v8, v13

    .line 1875
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1878
    :cond_20b
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1879
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1856
    :pswitch_214
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1855
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1858
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_228

    int-to-long v8, v13

    .line 1859
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1862
    :cond_228
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1863
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1b7

    .line 1840
    :pswitch_231
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1839
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1842
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_245

    int-to-long v8, v13

    .line 1843
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1846
    :cond_245
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1847
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1824
    :pswitch_24f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1823
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeBoolListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1826
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_263

    int-to-long v8, v13

    .line 1827
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1830
    :cond_263
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1831
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1808
    :pswitch_26d
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1807
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1810
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_281

    int-to-long v8, v13

    .line 1811
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1814
    :cond_281
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1815
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1792
    :pswitch_28b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1791
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1794
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_29f

    int-to-long v8, v13

    .line 1795
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1798
    :cond_29f
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1799
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1776
    :pswitch_2a9
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1775
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1778
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2bd

    int-to-long v8, v13

    .line 1779
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1782
    :cond_2bd
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1783
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1760
    :pswitch_2c7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1759
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1762
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2db

    int-to-long v8, v13

    .line 1763
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1766
    :cond_2db
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1767
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1744
    :pswitch_2e5
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1743
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1746
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_2f9

    int-to-long v8, v13

    .line 1747
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1750
    :cond_2f9
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1751
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1728
    :pswitch_303
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1727
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1730
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_317

    int-to-long v8, v13

    .line 1731
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1734
    :cond_317
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1735
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1712
    :pswitch_321
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1711
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_552

    .line 1714
    iget-boolean v8, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v8, :cond_335

    int-to-long v8, v13

    .line 1715
    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1718
    :cond_335
    invoke-static {v11}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    .line 1719
    invoke-static {v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1b7

    .line 1706
    :pswitch_33f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1705
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1701
    :pswitch_34b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1700
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1696
    :pswitch_357
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1695
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1691
    :pswitch_363
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1690
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1686
    :pswitch_36f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1685
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumList(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1681
    :pswitch_37b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1680
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1676
    :pswitch_387
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1675
    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeByteStringList(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_74

    .line 1671
    :pswitch_393
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1670
    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    .line 1666
    :pswitch_3a3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeStringList(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_74

    .line 1662
    :pswitch_3af
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1661
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeBoolList(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1657
    :pswitch_3bb
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1656
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1652
    :pswitch_3c7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1651
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1647
    :pswitch_3d3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1646
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1642
    :pswitch_3df
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1641
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1637
    :pswitch_3eb
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1636
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1632
    :pswitch_3f7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1631
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    .line 1627
    :pswitch_403
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1626
    invoke-static {v11, v5, v7}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_74

    :pswitch_40f
    move v5, v12

    .line 1615
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1620
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    .line 1621
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    .line 1618
    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeGroupSize(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    :pswitch_426
    move v5, v12

    .line 1609
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1611
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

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

    .line 1603
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1605
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v0

    goto :goto_435

    :pswitch_44f
    move v5, v12

    .line 1597
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1599
    invoke-static {v11, v14, v15}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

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

    .line 1591
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1593
    invoke-static {v11, v7}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v0

    goto :goto_45a

    :pswitch_474
    move v5, v12

    .line 1585
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1587
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_435

    :pswitch_484
    move v5, v12

    .line 1579
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1581
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v0

    goto :goto_435

    :pswitch_494
    move v5, v12

    .line 1572
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1574
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    .line 1575
    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result v0

    goto :goto_435

    :pswitch_4a6
    move v5, v12

    .line 1565
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    .line 1567
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1568
    invoke-direct {v0, v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v8

    invoke-static {v11, v5, v8}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v5

    goto/16 :goto_74

    :pswitch_4bb
    move v5, v12

    .line 1554
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1556
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 1557
    instance-of v5, v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    if-eqz v5, :cond_4d2

    .line 1558
    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result v0

    goto/16 :goto_435

    .line 1560
    :cond_4d2
    check-cast v0, Ljava/lang/String;

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v0

    goto/16 :goto_435

    :pswitch_4da
    move v5, v12

    .line 1548
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    const/4 v5, 0x1

    .line 1550
    invoke-static {v11, v5}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_4e8
    move v5, v12

    .line 1542
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1544
    invoke-static {v11, v7}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_4f5
    move v5, v12

    .line 1536
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1538
    invoke-static {v11, v14, v15}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_502
    move v5, v12

    .line 1530
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1532
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v11, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    goto/16 :goto_435

    :pswitch_513
    move v5, v12

    .line 1524
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1526
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v0

    goto/16 :goto_435

    :pswitch_524
    move v5, v12

    .line 1518
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_43b

    .line 1520
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v0

    goto/16 :goto_435

    :pswitch_535
    move v8, v5

    move v5, v12

    .line 1512
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_462

    .line 1514
    invoke-static {v11, v8}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v0

    goto/16 :goto_45a

    :pswitch_543
    move v5, v12

    .line 1506
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_552

    const-wide/16 v8, 0x0

    .line 1508
    invoke-static {v11, v8, v9}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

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

    .line 2052
    iget-object v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getUnknownFieldsSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v2

    add-int v9, v16, v2

    .line 2054
    iget-boolean v2, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_574

    .line 2055
    iget-object v0, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->getSerializedSize()I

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

    .line 958
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v1, v0, :cond_22d

    .line 960
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 961
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v4

    .line 963
    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    .line 965
    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/16 v7, 0x25

    packed-switch v3, :pswitch_data_24c

    goto/16 :goto_229

    .line 1165
    :pswitch_1e
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1166
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x35

    .line 1167
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_2e
    add-int/2addr v2, v3

    goto/16 :goto_229

    .line 1160
    :pswitch_31
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1161
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1155
    :pswitch_42
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1156
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1150
    :pswitch_4f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1151
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1145
    :pswitch_60
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1146
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1140
    :pswitch_6d
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1141
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1135
    :pswitch_7a
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1136
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1130
    :pswitch_87
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1131
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1124
    :pswitch_98
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1125
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x35

    .line 1126
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1118
    :pswitch_a9
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1120
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1113
    :pswitch_bd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1114
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    .line 1108
    :pswitch_cf
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1109
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1103
    :pswitch_dd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1104
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1098
    :pswitch_ef
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1099
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1093
    :pswitch_fd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1094
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1088
    :pswitch_10f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1089
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1083
    :pswitch_121
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1084
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    .line 1076
    :pswitch_133
    invoke-direct {p0, p1, v4, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1079
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_149
    mul-int/lit8 v2, v2, 0x35

    .line 1073
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_155
    mul-int/lit8 v2, v2, 0x35

    .line 1070
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1031
    :pswitch_161
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16b

    .line 1033
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v7

    :cond_16b
    :goto_16b
    mul-int/lit8 v2, v2, 0x35

    add-int/2addr v2, v7

    goto/16 :goto_229

    :pswitch_170
    mul-int/lit8 v2, v2, 0x35

    .line 1025
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_17c
    mul-int/lit8 v2, v2, 0x35

    .line 1022
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_184
    mul-int/lit8 v2, v2, 0x35

    .line 1019
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_190
    mul-int/lit8 v2, v2, 0x35

    .line 1016
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_198
    mul-int/lit8 v2, v2, 0x35

    .line 1013
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a0
    mul-int/lit8 v2, v2, 0x35

    .line 1010
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a8
    mul-int/lit8 v2, v2, 0x35

    .line 1007
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 999
    :pswitch_1b4
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16b

    .line 1001
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_16b

    :pswitch_1bf
    mul-int/lit8 v2, v2, 0x35

    .line 994
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1cd
    mul-int/lit8 v2, v2, 0x35

    .line 991
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1d9
    mul-int/lit8 v2, v2, 0x35

    .line 988
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1e1
    mul-int/lit8 v2, v2, 0x35

    .line 985
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1ed
    mul-int/lit8 v2, v2, 0x35

    .line 982
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1f5
    mul-int/lit8 v2, v2, 0x35

    .line 979
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_201
    mul-int/lit8 v2, v2, 0x35

    .line 976
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_20d
    mul-int/lit8 v2, v2, 0x35

    .line 973
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_219
    mul-int/lit8 v2, v2, 0x35

    .line 970
    invoke-static {p1, v5, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    .line 969
    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :cond_229
    :goto_229
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_5

    :cond_22d
    mul-int/lit8 v2, v2, 0x35

    .line 1176
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v2, v0

    .line 1178
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_24b

    mul-int/lit8 v2, v2, 0x35

    .line 1179
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->hashCode()I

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

    .line 4490
    :goto_7
    iget v5, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v6, 0x1

    if-ge v2, v5, :cond_9c

    .line 4491
    iget-object v5, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v9, v5, v2

    .line 4492
    invoke-direct {p0, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 4493
    invoke-direct {p0, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v13

    .line 4495
    iget-object v7, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v8, v9, 0x2

    aget v7, v7, v8

    and-int v8, v7, v0

    ushr-int/lit8 v7, v7, 0x14

    shl-int v12, v6, v7

    if-eq v8, v3, :cond_32

    if-eq v8, v0, :cond_2f

    .line 4501
    sget-object v3, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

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

    .line 4505
    :goto_34
    invoke-static {v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isRequired(I)Z

    move-result v3

    move-object v7, p0

    move-object v8, p1

    if-eqz v3, :cond_43

    .line 4506
    invoke-direct/range {v7 .. v12}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-nez p0, :cond_43

    return v1

    .line 4515
    :cond_43
    invoke-static {v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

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

    .line 4538
    :cond_64
    invoke-direct {v7, v8, v13, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMapInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4532
    :cond_6b
    invoke-direct {v7, v8, v5, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4533
    invoke-direct {v7, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/permission/jarjar/com/google/protobuf/Schema;)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4526
    :cond_7c
    invoke-direct {v7, v8, v13, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isListInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4518
    :cond_83
    invoke-direct/range {v7 .. v12}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4520
    invoke-direct {v7, v9}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/permission/jarjar/com/google/protobuf/Schema;)Z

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

    .line 4547
    iget-boolean p0, v7, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz p0, :cond_af

    .line 4548
    iget-object p0, v7, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result p0

    if-nez p0, :cond_af

    return v1

    :cond_af
    return v6
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .registers 9

    .line 4313
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_8e

    .line 4319
    :cond_8
    instance-of v0, p1, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_18

    .line 4320
    move-object v0, p1

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    .line 4321
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    .line 4322
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    .line 4323
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 4326
    :cond_18
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    :goto_1c
    if-ge v1, v0, :cond_80

    .line 4328
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    .line 4329
    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 4330
    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v2

    const/16 v5, 0x9

    if-eq v2, v5, :cond_6a

    const/16 v5, 0x3c

    if-eq v2, v5, :cond_52

    const/16 v5, 0x44

    if-eq v2, v5, :cond_52

    packed-switch v2, :pswitch_data_90

    goto :goto_7d

    .line 4379
    :pswitch_3a
    sget-object v2, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_7d

    .line 4381
    iget-object v6, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    invoke-interface {v6, v5}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, p1, v3, v4, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_7d

    .line 4375
    :pswitch_4c
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->listFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

    invoke-interface {v2, p1, v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;->makeImmutableListAt(Ljava/lang/Object;J)V

    goto :goto_7d

    .line 4339
    :cond_52
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-direct {p0, p1, v2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4340
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    goto :goto_7d

    .line 4333
    :cond_6a
    :pswitch_6a
    invoke-direct {p0, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4334
    invoke-direct {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    :cond_7d
    :goto_7d
    add-int/lit8 v1, v1, 0x3

    goto :goto_1c

    .line 4387
    :cond_80
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4388
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_8e

    .line 4389
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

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

    .line 1187
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 1189
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 1191
    :goto_7
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    if-ge v0, v1, :cond_12

    .line 1193
    invoke-direct {p0, p1, p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V

    add-int/lit8 v0, v0, 0x3

    goto :goto_7

    .line 1196
    :cond_12
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1198
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_20

    .line 1199
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->mergeExtensions(Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_20
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)V
    .registers 13

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 4308
    invoke-virtual/range {v0 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    return-void
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 2

    .line 799
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;

    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    invoke-interface {v0, p0}, Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;->newInstance(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method parseMessage(Ljava/lang/Object;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move/from16 v15, p5

    move-object/from16 v7, p6

    .line 3936
    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3937
    sget-object v9, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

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

    .line 3944
    aget-byte v3, v2, v3

    if-gez v3, :cond_2c

    .line 3946
    invoke-static {v3, v2, v13, v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 3947
    iget v3, v7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_2c
    move/from16 v25, v13

    move v13, v3

    move/from16 v3, v25

    ushr-int/lit8 v14, v13, 0x3

    and-int/lit8 v7, v13, 0x7

    const v17, 0xfffff

    const/4 v10, 0x3

    if-le v14, v5, :cond_41

    .line 3952
    div-int/2addr v6, v10

    invoke-direct {v0, v14, v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->positionForFieldNumber(II)I

    move-result v5

    goto :goto_45

    .line 3954
    :cond_41
    invoke-direct {v0, v14}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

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

    .line 3961
    :cond_57
    iget-object v6, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v18, v5, 0x1

    aget v6, v6, v18

    move/from16 v18, v11

    .line 3962
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->type(I)I

    move-result v11

    move/from16 v19, v3

    .line 3963
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/16 v10, 0x11

    if-gt v11, v10, :cond_2e0

    .line 3966
    iget-object v10, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->buffer:[I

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

    .line 3973
    invoke-virtual {v9, v1, v2, v3, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_88
    if-ne v10, v13, :cond_8d

    move/from16 v12, v16

    goto :goto_9b

    :cond_8d
    int-to-long v2, v10

    .line 3981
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

    .line 4115
    invoke-direct {v0, v1, v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    shl-int/lit8 v3, v14, 0x3

    or-int/lit8 v7, v3, 0x4

    .line 4120
    invoke-direct {v0, v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v3

    move-object/from16 v4, p2

    move/from16 v6, p4

    move-object/from16 v8, p6

    move v11, v5

    move/from16 v5, v19

    .line 4118
    invoke-static/range {v2 .. v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object/from16 v25, v4

    move-object v4, v2

    move-object v2, v8

    move-object/from16 v8, v25

    .line 4126
    invoke-direct {v0, v1, v11, v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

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

    .line 4105
    invoke-static {v8, v3, v2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4106
    iget-wide v3, v2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 4107
    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    move-object v3, v2

    move-object v2, v1

    move-object v1, v9

    move-object v9, v3

    move-wide/from16 v3, v22

    .line 4106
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

    .line 4096
    invoke-static {v8, v3, v9}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4097
    iget v6, v9, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4098
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    .line 4097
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

    .line 4077
    invoke-static {v8, v3, v9}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4078
    iget v7, v9, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4079
    invoke-direct {v0, v11}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;

    .line 4080
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isLegacyEnumIsClosed(I)Z

    .line 4084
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

    .line 4069
    invoke-static {v8, v3, v9}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4070
    iget-object v6, v9, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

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

    .line 4058
    invoke-direct {v0, v4, v11}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 4061
    invoke-direct {v0, v11}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v2

    move-object v6, v4

    move v4, v3

    move-object v3, v8

    move-object v8, v6

    move-object v6, v9

    move-object v9, v5

    move/from16 v5, p4

    .line 4060
    invoke-static/range {v1 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v4, v1

    move-object v1, v3

    move-object v3, v6

    .line 4062
    invoke-direct {v0, v8, v11, v4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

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

    .line 4046
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v6

    if-eqz v6, :cond_1d2

    .line 4047
    invoke-static {v1, v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    goto :goto_1d6

    .line 4049
    :cond_1d2
    invoke-static {v1, v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeString([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4051
    :goto_1d6
    iget-object v6, v3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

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

    .line 4038
    invoke-static {v1, v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-wide/from16 v22, v5

    .line 4039
    iget-wide v4, v3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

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
    invoke-static {v8, v5, v6, v4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    goto :goto_197

    :pswitch_201
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v13, v19

    move-wide/from16 v5, v22

    move-object/from16 v1, p2

    if-ne v7, v2, :cond_217

    .line 4030
    invoke-static {v1, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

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

    .line 4021
    invoke-static {v1, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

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

    .line 4012
    invoke-static {v9, v13, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 4013
    iget v6, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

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

    .line 4003
    invoke-static {v9, v13, v8}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4004
    iget-wide v5, v8, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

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

    .line 3994
    invoke-static {v9, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-static {v1, v4, v5, v2}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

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

    .line 3986
    invoke-static {v9, v13}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v6

    invoke-static {v1, v4, v5, v6, v7}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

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

    .line 4137
    invoke-virtual {v3, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 4138
    invoke-interface {v2}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v6

    if-nez v6, :cond_30f

    .line 4139
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_306

    const/16 v6, 0xa

    goto :goto_308

    :cond_306
    mul-int/lit8 v6, v6, 0x2

    .line 4141
    :goto_308
    invoke-interface {v2, v6}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 4143
    invoke-virtual {v3, v1, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_30f
    move-object v6, v2

    .line 4147
    invoke-direct {v0, v8}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object v1

    move-object v2, v9

    move-object v9, v3

    move-object v3, v2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v4, v13

    move/from16 v2, v21

    .line 4146
    invoke-static/range {v1 .. v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/permission/jarjar/com/google/protobuf/Schema;I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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

    .line 4154
    invoke-direct/range {v0 .. v14}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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

    .line 4173
    invoke-direct/range {v0 .. v8}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->parseMapField(Ljava/lang/Object;[BIIIJLcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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

    .line 4181
    invoke-direct/range {v0 .. v13}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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

    .line 4203
    :cond_41a
    iget-boolean v1, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_43a

    iget-object v1, v13, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    .line 4204
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v3

    if-eq v1, v3, :cond_43a

    .line 4205
    iget-object v5, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    iget-object v6, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object v7, v13

    .line 4206
    invoke-static/range {v0 .. v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v6, v4

    move/from16 v7, p4

    :goto_438
    move v3, v2

    goto :goto_44c

    :cond_43a
    move-object/from16 v6, p1

    .line 4218
    invoke-static {v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    .line 4217
    invoke-static/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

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

    .line 4222
    invoke-virtual {v9, v6, v0, v1, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4225
    :cond_46d
    iget v0, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v1, 0x0

    move v9, v0

    move-object v3, v1

    :goto_472
    iget v0, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v9, v0, :cond_48a

    .line 4226
    iget-object v0, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->intArray:[I

    aget v2, v0, v9

    iget-object v4, v10, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-object/from16 v5, p1

    move-object v1, v6

    move-object v0, v10

    .line 4227
    invoke-direct/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    add-int/lit8 v9, v9, 0x1

    goto :goto_472

    :cond_48a
    move-object v1, v6

    move-object v0, v10

    if-eqz v3, :cond_493

    .line 4235
    iget-object v0, v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 4236
    invoke-virtual {v0, v1, v3}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_493
    if-nez v15, :cond_49d

    if-ne v8, v7, :cond_498

    goto :goto_4a1

    .line 4240
    :cond_498
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_49d
    if-gt v8, v7, :cond_4a2

    if-ne v13, v15, :cond_4a2

    :goto_4a1
    return v8

    .line 4244
    :cond_4a2
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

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

.method public writeTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 5

    .line 2072
    invoke-interface {p2}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->fieldOrder()Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;->DESCENDING:Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_c

    .line 2073
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void

    .line 2075
    :cond_c
    invoke-direct {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method
