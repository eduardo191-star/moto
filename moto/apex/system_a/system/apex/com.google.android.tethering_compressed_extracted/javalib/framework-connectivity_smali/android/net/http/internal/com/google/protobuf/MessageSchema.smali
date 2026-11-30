.class final Landroid/net/http/internal/com/google/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "MessageSchema.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Schema;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/com/google/protobuf/Schema<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final blacklist CHECK_INITIALIZED_BIT:I = 0x400

.field private static final blacklist EMPTY_INT_ARRAY:[I

.field private static final blacklist ENFORCE_UTF8_MASK:I = 0x20000000

.field private static final blacklist FIELD_TYPE_MASK:I = 0xff00000

.field private static final blacklist HAS_HAS_BIT:I = 0x1000

.field private static final blacklist INTS_PER_FIELD:I = 0x3

.field private static final blacklist LEGACY_ENUM_IS_CLOSED_BIT:I = 0x800

.field private static final blacklist LEGACY_ENUM_IS_CLOSED_MASK:I = -0x80000000

.field private static final blacklist NO_PRESENCE_SENTINEL:I = 0xfffff

.field private static final blacklist OFFSET_BITS:I = 0x14

.field private static final blacklist OFFSET_MASK:I = 0xfffff

.field static final blacklist ONEOF_TYPE_OFFSET:I = 0x33

.field private static final blacklist REQUIRED_BIT:I = 0x100

.field private static final blacklist REQUIRED_MASK:I = 0x10000000

.field private static final blacklist UNSAFE:Lsun/misc/Unsafe;

.field private static final blacklist UTF8_CHECK_BIT:I = 0x200


# instance fields
.field private final blacklist buffer:[I

.field private final blacklist checkInitializedCount:I

.field private final blacklist defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

.field private final blacklist extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation
.end field

.field private final blacklist hasExtensions:Z

.field private final blacklist intArray:[I

.field private final blacklist listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

.field private final blacklist lite:Z

.field private final blacklist mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

.field private final blacklist maxFieldNumber:I

.field private final blacklist minFieldNumber:I

.field private final blacklist newInstanceSchema:Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;

.field private final blacklist objects:[Ljava/lang/Object;

.field private final blacklist repeatedFieldOffsetStart:I

.field private final blacklist unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation
.end field

.field private final blacklist useCachedSizeField:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 73
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 93
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor blacklist <init>([I[Ljava/lang/Object;IILandroid/net/http/internal/com/google/protobuf/MessageLite;Z[IIILandroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)V
    .registers 16
    .param p1, "buffer"    # [I
    .param p2, "objects"    # [Ljava/lang/Object;
    .param p3, "minFieldNumber"    # I
    .param p4, "maxFieldNumber"    # I
    .param p5, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p6, "useCachedSizeField"    # Z
    .param p7, "intArray"    # [I
    .param p8, "checkInitialized"    # I
    .param p9, "mapFieldPositions"    # I
    .param p10, "newInstanceSchema"    # Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .param p11, "listFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .param p14, "mapFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[",
            "Ljava/lang/Object;",
            "II",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Z[III",
            "Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;",
            "Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;",
            ")V"
        }
    .end annotation

    .line 193
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p12, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local p13, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    .line 195
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 196
    iput p3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->minFieldNumber:I

    .line 197
    iput p4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    .line 199
    instance-of v0, p5, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->lite:Z

    .line 200
    if-eqz p13, :cond_19

    invoke-virtual {p13, p5}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->hasExtensions(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    .line 201
    iput-boolean p6, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    .line 203
    iput-object p7, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    .line 204
    iput p8, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    .line 205
    iput p9, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    .line 207
    iput-object p10, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newInstanceSchema:Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;

    .line 208
    iput-object p11, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 209
    iput-object p12, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    .line 210
    iput-object p13, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    .line 211
    iput-object p5, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 212
    iput-object p14, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 213
    return-void
.end method

.method private blacklist arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 6
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)Z"
        }
    .end annotation

    .line 4747
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static blacklist booleanAt(Ljava/lang/Object;J)Z
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)Z"
        }
    .end annotation

    .line 4722
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v0

    return v0
.end method

.method private static blacklist checkMutable(Ljava/lang/Object;)V
    .registers 4
    .param p0, "message"    # Ljava/lang/Object;

    .line 4700
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 4703
    return-void

    .line 4701
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mutating immutable message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist decodeMapEntry([BIILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 22
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">([BII",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3512
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p4, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p5, "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    move-object/from16 v1, p1

    move-object/from16 v7, p4

    move-object/from16 v6, p6

    move/from16 v0, p2

    invoke-static {v1, v0, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3513
    .end local p2    # "position":I
    .local v0, "position":I
    iget v8, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3514
    .local v8, "length":I
    if-ltz v8, :cond_8b

    sub-int v2, p3, v0

    if-gt v8, v2, :cond_8b

    .line 3517
    add-int v9, v0, v8

    .line 3518
    .local v9, "end":I
    iget-object v2, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 3519
    .local v2, "key":Ljava/lang/Object;, "TK;"
    iget-object v3, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    move-object v10, v2

    move-object v11, v3

    .line 3520
    .end local v2    # "key":Ljava/lang/Object;, "TK;"
    .local v10, "key":Ljava/lang/Object;, "TK;"
    .local v11, "value":Ljava/lang/Object;, "TV;"
    :goto_1c
    if-ge v0, v9, :cond_7a

    .line 3521
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "position":I
    .local v2, "position":I
    aget-byte v0, v1, v0

    .line 3522
    .local v0, "tag":I
    if-gez v0, :cond_2c

    .line 3523
    invoke-static {v0, v1, v2, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3524
    iget v0, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    move v12, v0

    goto :goto_2d

    .line 3522
    :cond_2c
    move v12, v0

    .line 3526
    .end local v0    # "tag":I
    .local v12, "tag":I
    :goto_2d
    ushr-int/lit8 v13, v12, 0x3

    .line 3527
    .local v13, "fieldNumber":I
    and-int/lit8 v14, v12, 0x7

    .line 3528
    .local v14, "wireType":I
    packed-switch v13, :pswitch_data_94

    move/from16 v3, p3

    goto :goto_75

    .line 3538
    :pswitch_37
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v0

    if-ne v14, v0, :cond_54

    .line 3539
    iget-object v4, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 3545
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 3540
    move-object v0, p0

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->decodeMapEntryValue([BIILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3547
    iget-object v11, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3548
    move-object/from16 v1, p1

    move v0, v2

    goto :goto_1c

    .line 3538
    :cond_54
    move-object/from16 v1, p1

    move/from16 v3, p3

    goto :goto_75

    .line 3530
    :pswitch_59
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v0

    if-ne v14, v0, :cond_71

    .line 3531
    iget-object v4, v7, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 3532
    const/4 v5, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->decodeMapEntryValue([BIILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3533
    iget-object v10, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3534
    move v0, v2

    goto :goto_1c

    .line 3530
    :cond_71
    move-object/from16 v1, p1

    move/from16 v3, p3

    .line 3554
    :goto_75
    invoke-static {v12, v1, v2, v3, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->skipField(I[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3555
    .end local v2    # "position":I
    .end local v12    # "tag":I
    .end local v13    # "fieldNumber":I
    .end local v14    # "wireType":I
    .local v0, "position":I
    goto :goto_1c

    .line 3556
    :cond_7a
    move/from16 v3, p3

    if-ne v0, v9, :cond_84

    .line 3559
    move-object/from16 v2, p5

    invoke-interface {v2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3560
    return v9

    .line 3557
    :cond_84
    move-object/from16 v2, p5

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    .line 3514
    .end local v9    # "end":I
    .end local v10    # "key":Ljava/lang/Object;, "TK;"
    .end local v11    # "value":Ljava/lang/Object;, "TV;"
    :cond_8b
    move/from16 v3, p3

    move-object/from16 v2, p5

    .line 3515
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    :pswitch_data_94
    .packed-switch 0x1
        :pswitch_59
        :pswitch_37
    .end packed-switch
.end method

.method private blacklist decodeMapEntryValue([BIILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 11
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "fieldType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3444
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p5, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_b4

    .line 3498
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unsupported field type."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3495
    :pswitch_13
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3496
    goto/16 :goto_b3

    .line 3491
    :pswitch_19
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3492
    iget-wide v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3493
    goto/16 :goto_b3

    .line 3487
    :pswitch_2b
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3488
    iget v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3489
    goto/16 :goto_b3

    .line 3484
    :pswitch_3d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p5}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 3483
    invoke-static {v0, p1, p2, p3, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3485
    goto :goto_b3

    .line 3478
    :pswitch_4a
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3479
    iget-wide v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3480
    goto :goto_b3

    .line 3473
    :pswitch_57
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3474
    iget v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3475
    goto :goto_b3

    .line 3467
    :pswitch_64
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3468
    add-int/lit8 p2, p2, 0x4

    .line 3469
    goto :goto_b3

    .line 3463
    :pswitch_71
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3464
    add-int/lit8 p2, p2, 0x8

    .line 3465
    goto :goto_b3

    .line 3458
    :pswitch_7e
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3459
    add-int/lit8 p2, p2, 0x4

    .line 3460
    goto :goto_b3

    .line 3453
    :pswitch_8b
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3454
    add-int/lit8 p2, p2, 0x8

    .line 3455
    goto :goto_b3

    .line 3450
    :pswitch_98
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBytes([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3451
    goto :goto_b3

    .line 3446
    :pswitch_9d
    invoke-static {p1, p2, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3447
    iget-wide v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_ab

    const/4 v0, 0x1

    goto :goto_ac

    :cond_ab
    const/4 v0, 0x0

    :goto_ac
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3448
    nop

    .line 3500
    :goto_b3
    return p2

    :pswitch_data_b4
    .packed-switch 0x1
        :pswitch_9d
        :pswitch_98
        :pswitch_8b
        :pswitch_7e
        :pswitch_7e
        :pswitch_71
        :pswitch_71
        :pswitch_64
        :pswitch_57
        :pswitch_57
        :pswitch_57
        :pswitch_4a
        :pswitch_4a
        :pswitch_3d
        :pswitch_2b
        :pswitch_19
        :pswitch_13
    .end packed-switch
.end method

.method private static blacklist doubleAt(Ljava/lang/Object;J)D
    .registers 5
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)D"
        }
    .end annotation

    .line 4706
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist equals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 14
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)Z"
        }
    .end annotation

    .line 826
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 827
    .local v0, "typeAndOffset":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 829
    .local v1, "offset":J
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v3, :pswitch_data_1da

    .line 951
    return v5

    .line 946
    :pswitch_12
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 948
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    .line 947
    invoke-static {v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    move v4, v5

    goto :goto_29

    :cond_28
    nop

    .line 946
    :goto_29
    return v4

    .line 926
    :pswitch_2a
    nop

    .line 927
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 926
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    return v3

    .line 923
    :pswitch_38
    nop

    .line 924
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 923
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    return v3

    .line 887
    :pswitch_46
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 889
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    .line 888
    invoke-static {v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    move v4, v5

    goto :goto_5d

    :cond_5c
    nop

    .line 887
    :goto_5d
    return v4

    .line 884
    :pswitch_5e
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_72

    .line 885
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_72

    move v4, v5

    goto :goto_73

    :cond_72
    nop

    .line 884
    :goto_73
    return v4

    .line 881
    :pswitch_74
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_86

    .line 882
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_86

    move v4, v5

    goto :goto_87

    :cond_86
    nop

    .line 881
    :goto_87
    return v4

    .line 878
    :pswitch_88
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_9c

    .line 879
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_9c

    move v4, v5

    goto :goto_9d

    :cond_9c
    nop

    .line 878
    :goto_9d
    return v4

    .line 875
    :pswitch_9e
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_b0

    .line 876
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_b0

    move v4, v5

    goto :goto_b1

    :cond_b0
    nop

    .line 875
    :goto_b1
    return v4

    .line 872
    :pswitch_b2
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_c4

    .line 873
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_c4

    move v4, v5

    goto :goto_c5

    :cond_c4
    nop

    .line 872
    :goto_c5
    return v4

    .line 869
    :pswitch_c6
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_d8

    .line 870
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_d8

    move v4, v5

    goto :goto_d9

    :cond_d8
    nop

    .line 869
    :goto_d9
    return v4

    .line 865
    :pswitch_da
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_f0

    .line 867
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    .line 866
    invoke-static {v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f0

    move v4, v5

    goto :goto_f1

    :cond_f0
    nop

    .line 865
    :goto_f1
    return v4

    .line 861
    :pswitch_f2
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_108

    .line 863
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    .line 862
    invoke-static {v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_108

    move v4, v5

    goto :goto_109

    :cond_108
    nop

    .line 861
    :goto_109
    return v4

    .line 857
    :pswitch_10a
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_120

    .line 859
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    .line 858
    invoke-static {v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_120

    move v4, v5

    goto :goto_121

    :cond_120
    nop

    .line 857
    :goto_121
    return v4

    .line 854
    :pswitch_122
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_134

    .line 855
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v6

    if-ne v3, v6, :cond_134

    move v4, v5

    goto :goto_135

    :cond_134
    nop

    .line 854
    :goto_135
    return v4

    .line 851
    :pswitch_136
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_148

    .line 852
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_148

    move v4, v5

    goto :goto_149

    :cond_148
    nop

    .line 851
    :goto_149
    return v4

    .line 848
    :pswitch_14a
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_15e

    .line 849
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_15e

    move v4, v5

    goto :goto_15f

    :cond_15e
    nop

    .line 848
    :goto_15f
    return v4

    .line 845
    :pswitch_160
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_172

    .line 846
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v3, v6, :cond_172

    move v4, v5

    goto :goto_173

    :cond_172
    nop

    .line 845
    :goto_173
    return v4

    .line 842
    :pswitch_174
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_188

    .line 843
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_188

    move v4, v5

    goto :goto_189

    :cond_188
    nop

    .line 842
    :goto_189
    return v4

    .line 839
    :pswitch_18a
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_19e

    .line 840
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_19e

    move v4, v5

    goto :goto_19f

    :cond_19e
    nop

    .line 839
    :goto_19f
    return v4

    .line 835
    :pswitch_1a0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_1ba

    .line 836
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    .line 837
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v6

    if-ne v3, v6, :cond_1ba

    move v4, v5

    goto :goto_1bb

    :cond_1ba
    nop

    .line 835
    :goto_1bb
    return v4

    .line 831
    :pswitch_1bc
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_1d8

    .line 832
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v6

    .line 833
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v8

    cmp-long v3, v6, v8

    if-nez v3, :cond_1d8

    move v4, v5

    goto :goto_1d9

    :cond_1d8
    nop

    .line 831
    :goto_1d9
    return v4

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_1bc
        :pswitch_1a0
        :pswitch_18a
        :pswitch_174
        :pswitch_160
        :pswitch_14a
        :pswitch_136
        :pswitch_122
        :pswitch_10a
        :pswitch_f2
        :pswitch_da
        :pswitch_c6
        :pswitch_b2
        :pswitch_9e
        :pswitch_88
        :pswitch_74
        :pswitch_5e
        :pswitch_46
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_2a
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

.method private blacklist filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "pos"    # I
    .param p5, "containerMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "ITUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Ljava/lang/Object;",
            ")TUB;"
        }
    .end annotation

    .line 4423
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p3, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p4, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 4424
    .local v2, "fieldNumber":I
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    .line 4425
    .local v8, "offset":J
    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    .line 4426
    .local v10, "mapField":Ljava/lang/Object;
    if-nez v10, :cond_13

    .line 4427
    return-object p3

    .line 4429
    :cond_13
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v4

    .line 4430
    .local v4, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    if-nez v4, :cond_1a

    .line 4431
    return-object p3

    .line 4433
    :cond_1a
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v0, v10}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 4435
    .local v3, "mapData":Ljava/util/Map;, "Ljava/util/Map<**>;"
    nop

    .line 4436
    move-object v0, p0

    move v1, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterUnknownEnumMap(IILjava/util/Map;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 4444
    return-object p3
.end method

.method private blacklist filterUnknownEnumMap(IILjava/util/Map;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    .param p1, "pos"    # I
    .param p2, "number"    # I
    .param p4, "enumVerifier"    # Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .param p7, "containerMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            "UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;",
            "TUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Ljava/lang/Object;",
            ")TUB;"
        }
    .end annotation

    .line 4456
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p3, "mapData":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .local p5, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p6, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 4457
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v0

    .line 4458
    .local v0, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<TK;TV;>;>;"
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    .line 4459
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 4460
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {p4, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v3

    if-nez v3, :cond_67

    .line 4461
    if-nez p5, :cond_34

    .line 4462
    invoke-virtual {p6, p7}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    .line 4464
    :cond_34
    nop

    .line 4465
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 4466
    .local v3, "entrySize":I
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedBuilder(I)Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;

    move-result-object v4

    .line 4467
    .local v4, "codedBuilder":Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;
    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;->getCodedOutput()Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v5

    .line 4469
    .local v5, "codedOutput":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    :try_start_49
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v0, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_54} :catch_60

    .line 4473
    nop

    .line 4474
    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;->build()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v6

    invoke-virtual {p6, p5, p2, v6}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 4475
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_67

    .line 4470
    :catch_60
    move-exception v6

    .line 4472
    .local v6, "e":Ljava/io/IOException;
    new-instance v7, Ljava/lang/RuntimeException;

    invoke-direct {v7, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v7

    .line 4477
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    .end local v3    # "entrySize":I
    .end local v4    # "codedBuilder":Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;
    .end local v5    # "codedOutput":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .end local v6    # "e":Ljava/io/IOException;
    :cond_67
    :goto_67
    goto :goto_12

    .line 4478
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<TK;TV;>;>;"
    :cond_68
    return-object p5
.end method

.method private static blacklist floatAt(Ljava/lang/Object;J)F
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)F"
        }
    .end annotation

    .line 4710
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v0

    return v0
.end method

.method private blacklist getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .registers 4
    .param p1, "pos"    # I

    .line 3925
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 v1, p1, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method private blacklist getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 4
    .param p1, "pos"    # I

    .line 3921
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 v1, p1, 0x3

    mul-int/lit8 v1, v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method private blacklist getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 7
    .param p1, "pos"    # I

    .line 3910
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    div-int/lit8 v0, p1, 0x3

    mul-int/lit8 v0, v0, 0x2

    .line 3911
    .local v0, "index":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aget-object v1, v1, v0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 3912
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;
    if-eqz v1, :cond_d

    .line 3913
    return-object v1

    .line 3915
    :cond_d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    add-int/lit8 v4, v0, 0x1

    aget-object v3, v3, v4

    check-cast v3, Ljava/lang/Class;

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 3916
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aput-object v1, v2, v0

    .line 3917
    return-object v1
.end method

.method static blacklist getMutableUnknownFields(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 3
    .param p0, "message"    # Ljava/lang/Object;

    .line 3427
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 3428
    .local v0, "unknownFields":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_14

    .line 3429
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->newInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 3430
    move-object v1, p0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    iput-object v0, v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 3432
    :cond_14
    return-object v0
.end method

.method private blacklist getUnknownFieldsSerializedSize(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;TT;)I"
        }
    .end annotation

    .line 2063
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2064
    .local v0, "unknowns":Ljava/lang/Object;, "TUT;"
    invoke-virtual {p1, v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getSerializedSize(Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method private static blacklist intAt(Ljava/lang/Object;J)I
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    .line 4714
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v0

    return v0
.end method

.method private static blacklist isEnforceUtf8(I)Z
    .registers 2
    .param p0, "value"    # I

    .line 4672
    const/high16 v0, 0x20000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private blacklist isFieldPresent(Ljava/lang/Object;I)Z
    .registers 16
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)Z"
        }
    .end annotation

    .line 4760
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4761
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    .line 4762
    .local v2, "presenceFieldOffset":J
    const-wide/32 v4, 0xfffff

    cmp-long v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_ea

    .line 4763
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    .line 4764
    .local v1, "typeAndOffset":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    .line 4765
    .local v7, "offset":J
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v4

    const-wide/16 v9, 0x0

    packed-switch v4, :pswitch_data_fa

    .line 4810
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v4

    .line 4808
    :pswitch_2a
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_31

    move v5, v6

    :cond_31
    return v5

    .line 4806
    :pswitch_32
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_3b

    move v5, v6

    :cond_3b
    return v5

    .line 4804
    :pswitch_3c
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_43

    move v5, v6

    :cond_43
    return v5

    .line 4802
    :pswitch_44
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_4d

    move v5, v6

    :cond_4d
    return v5

    .line 4800
    :pswitch_4e
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_55

    move v5, v6

    :cond_55
    return v5

    .line 4798
    :pswitch_56
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_5d

    move v5, v6

    :cond_5d
    return v5

    .line 4796
    :pswitch_5e
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_65

    move v5, v6

    :cond_65
    return v5

    .line 4794
    :pswitch_66
    sget-object v4, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/http/internal/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v6

    return v4

    .line 4792
    :pswitch_72
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_79

    move v5, v6

    :cond_79
    return v5

    .line 4783
    :pswitch_7a
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 4784
    .local v4, "value":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_8b

    .line 4785
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v6

    return v5

    .line 4786
    :cond_8b
    instance-of v5, v4, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v5, :cond_97

    .line 4787
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v5, v4}, Landroid/net/http/internal/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v6

    return v5

    .line 4789
    :cond_97
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v5

    .line 4781
    .end local v4    # "value":Ljava/lang/Object;
    :pswitch_9d
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v4

    return v4

    .line 4779
    :pswitch_a2
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_a9

    move v5, v6

    :cond_a9
    return v5

    .line 4777
    :pswitch_aa
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_b3

    move v5, v6

    :cond_b3
    return v5

    .line 4775
    :pswitch_b4
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-eqz v4, :cond_bb

    move v5, v6

    :cond_bb
    return v5

    .line 4773
    :pswitch_bc
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_c5

    move v5, v6

    :cond_c5
    return v5

    .line 4771
    :pswitch_c6
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_cf

    move v5, v6

    :cond_cf
    return v5

    .line 4769
    :pswitch_d0
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    if-eqz v4, :cond_db

    move v5, v6

    :cond_db
    return v5

    .line 4767
    :pswitch_dc
    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v11

    cmp-long v4, v11, v9

    if-eqz v4, :cond_e9

    move v5, v6

    :cond_e9
    return v5

    .line 4813
    .end local v1    # "typeAndOffset":I
    .end local v7    # "offset":J
    :cond_ea
    ushr-int/lit8 v4, v0, 0x14

    shl-int v4, v6, v4

    .line 4814
    .local v4, "presenceMask":I
    and-int/2addr v1, v0

    int-to-long v7, v1

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v1

    and-int/2addr v1, v4

    if-eqz v1, :cond_f8

    move v5, v6

    :cond_f8
    return v5

    nop

    :pswitch_data_fa
    .packed-switch 0x0
        :pswitch_dc
        :pswitch_d0
        :pswitch_c6
        :pswitch_bc
        :pswitch_b4
        :pswitch_aa
        :pswitch_a2
        :pswitch_9d
        :pswitch_7a
        :pswitch_72
        :pswitch_66
        :pswitch_5e
        :pswitch_56
        :pswitch_4e
        :pswitch_44
        :pswitch_3c
        :pswitch_32
        :pswitch_2a
    .end packed-switch
.end method

.method private blacklist isFieldPresent(Ljava/lang/Object;IIII)Z
    .registers 7
    .param p2, "pos"    # I
    .param p3, "presenceFieldOffset"    # I
    .param p4, "presenceField"    # I
    .param p5, "presenceMask"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;IIII)Z"
        }
    .end annotation

    .line 4752
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const v0, 0xfffff

    if-ne p3, v0, :cond_a

    .line 4753
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    return v0

    .line 4755
    :cond_a
    and-int v0, p4, p5

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static blacklist isInitialized(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Schema;)Z
    .registers 5
    .param p0, "message"    # Ljava/lang/Object;
    .param p1, "typeAndOffset"    # I
    .param p2, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 4552
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 4553
    .local v0, "nested":Ljava/lang/Object;
    invoke-interface {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private static blacklist isLegacyEnumIsClosed(I)Z
    .registers 2
    .param p0, "value"    # I

    .line 4676
    const/high16 v0, -0x80000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private blacklist isListInitialized(Ljava/lang/Object;II)Z
    .registers 10
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<N:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "II)Z"
        }
    .end annotation

    .line 4558
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 4559
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<TN;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_12

    .line 4560
    return v2

    .line 4563
    :cond_12
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 4564
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2c

    .line 4565
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 4566
    .local v4, "nested":Ljava/lang/Object;, "TN;"
    invoke-interface {v1, v4}, Landroid/net/http/internal/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_29

    .line 4567
    const/4 v2, 0x0

    return v2

    .line 4564
    .end local v4    # "nested":Ljava/lang/Object;, "TN;"
    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 4570
    .end local v3    # "i":I
    :cond_2c
    return v2
.end method

.method private blacklist isMapInitialized(Ljava/lang/Object;II)Z
    .registers 13
    .param p2, "typeAndOffset"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)Z"
        }
    .end annotation

    .line 4574
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 4575
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<**>;"
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    .line 4576
    return v2

    .line 4578
    :cond_16
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    .line 4579
    .local v1, "mapDefaultEntry":Ljava/lang/Object;
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v3

    .line 4580
    .local v3, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<**>;"
    iget-object v4, v3, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v4

    sget-object v5, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-eq v4, v5, :cond_2b

    .line 4581
    return v2

    .line 4584
    :cond_2b
    const/4 v4, 0x0

    .line 4585
    .local v4, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_34
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 4586
    .local v6, "nested":Ljava/lang/Object;
    if-nez v4, :cond_4c

    .line 4587
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v4

    .line 4589
    :cond_4c
    invoke-interface {v4, v6}, Landroid/net/http/internal/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_54

    .line 4590
    const/4 v2, 0x0

    return v2

    .line 4592
    .end local v6    # "nested":Ljava/lang/Object;
    :cond_54
    goto :goto_34

    .line 4593
    :cond_55
    return v2
.end method

.method private static blacklist isMutable(Ljava/lang/Object;)Z
    .registers 2
    .param p0, "message"    # Ljava/lang/Object;

    .line 4684
    if-nez p0, :cond_4

    .line 4685
    const/4 v0, 0x0

    return v0

    .line 4690
    :cond_4
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_10

    .line 4691
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    return v0

    .line 4696
    :cond_10
    const/4 v0, 0x1

    return v0
.end method

.method private blacklist isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 9
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)Z"
        }
    .end annotation

    .line 4837
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4838
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    invoke-static {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    and-int/2addr v1, v0

    int-to-long v3, v1

    .line 4839
    invoke-static {p2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v1

    if-ne v2, v1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    .line 4838
    :goto_19
    return v1
.end method

.method private blacklist isOneofPresent(Ljava/lang/Object;II)Z
    .registers 7
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)Z"
        }
    .end annotation

    .line 4832
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4833
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v1

    if-ne v1, p2, :cond_11

    const/4 v1, 0x1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return v1
.end method

.method private static blacklist isRequired(I)Z
    .registers 2
    .param p0, "value"    # I

    .line 4668
    const/high16 v0, 0x10000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private static blacklist longAt(Ljava/lang/Object;J)J
    .registers 5
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    .line 4718
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist mergeFromHelper(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 23
    .param p4, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p5, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            "ET::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TET;>;>(",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "TET;>;TT;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2971
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<TET;>;"
    .local p3, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v1, p0

    move-object/from16 v7, p5

    const/4 v0, 0x0

    .line 2972
    .local v0, "unknownFields":Ljava/lang/Object;, "TUB;"
    const/4 v2, 0x0

    move-object v5, v0

    move-object v8, v2

    .line 2975
    .end local v0    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v5, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v8, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TET;>;"
    :goto_8
    :try_start_8
    invoke-interface/range {p4 .. p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v2

    move v9, v2

    .line 2976
    .local v9, "number":I
    invoke-direct {v1, v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v3
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_8eb

    move v10, v3

    .line 2977
    .local v10, "pos":I
    const/4 v11, 0x0

    if-gez v10, :cond_ee

    .line 2978
    const v0, 0x7fffffff

    if-ne v9, v0, :cond_3f

    .line 3412
    iget v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .local v4, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_1d
    iget v2, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v2, :cond_34

    .line 3413
    iget-object v2, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v2, v0

    .line 3414
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    move-object/from16 v2, p3

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    move-object v12, v1

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_34
    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object v12, v1

    .line 3417
    .end local v0    # "i":I
    if-eqz v4, :cond_3e

    .line 3418
    invoke-virtual {v6, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2979
    :cond_3e
    return-void

    .line 2983
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_3f
    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object v12, v1

    :try_start_44
    iget-boolean v0, v12, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-nez v0, :cond_4d

    .line 2984
    const/4 v0, 0x0

    move-object/from16 v1, p2

    move-object v4, v0

    goto :goto_56

    .line 2985
    :cond_4d
    iget-object v0, v12, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-object/from16 v1, p2

    invoke-virtual {v1, v7, v0, v9}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->findExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Ljava/lang/Object;

    move-result-object v0
    :try_end_55
    .catchall {:try_start_44 .. :try_end_55} :catchall_e1

    move-object v4, v0

    :goto_56
    nop

    .line 2987
    .local v4, "extension":Ljava/lang/Object;
    if-eqz v4, :cond_8c

    .line 2988
    if-nez v8, :cond_67

    .line 2989
    :try_start_5b
    invoke-virtual/range {p2 .. p3}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0
    :try_end_5f
    .catchall {:try_start_5b .. :try_end_5f} :catchall_61

    move-object v8, v0

    goto :goto_67

    .line 3412
    .end local v4    # "extension":Ljava/lang/Object;
    .end local v9    # "number":I
    .end local v10    # "pos":I
    :catchall_61
    move-exception v0

    move-object/from16 v14, p4

    move-object v1, v12

    goto/16 :goto_8f3

    .line 2991
    .restart local v4    # "extension":Ljava/lang/Object;
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_67
    :goto_67
    nop

    .line 2992
    move-object v3, v7

    move-object v7, v5

    move-object v5, v3

    move-object v3, v8

    move-object v8, v6

    move-object v6, v3

    move-object/from16 v3, p4

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v8    # "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TET;>;"
    .local v6, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TET;>;"
    .local v7, "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_70
    invoke-virtual/range {v1 .. v8}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->parseExtension(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/FieldSet;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_7e

    move-object v15, v4

    move-object v14, v5

    move-object v13, v7

    move-object v5, v8

    move-object v7, v3

    .line 3000
    .end local v4    # "extension":Ljava/lang/Object;
    .end local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v15, "extension":Ljava/lang/Object;
    move-object v5, v0

    move-object v8, v6

    move-object v1, v12

    move-object v7, v14

    goto :goto_8

    .line 3412
    .end local v0    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    .restart local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_7e
    move-exception v0

    move-object v14, v5

    move-object v13, v7

    move-object v5, v8

    move-object v7, v3

    move-object v1, v14

    move-object v14, v7

    move-object v7, v1

    move-object v8, v6

    move-object v1, v12

    move-object v6, v5

    move-object v5, v13

    .end local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v13, "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_8f3

    .line 3002
    .end local v6    # "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TET;>;"
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "extension":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v8    # "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TET;>;"
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_8c
    move-object v15, v4

    move-object v13, v5

    move-object v5, v6

    move-object v14, v7

    move-object/from16 v7, p4

    .end local v4    # "extension":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v15    # "extension":Ljava/lang/Object;
    :try_start_92
    invoke-virtual {v5, v7}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Landroid/net/http/internal/com/google/protobuf/Reader;)Z

    move-result v0
    :try_end_96
    .catchall {:try_start_92 .. :try_end_96} :catchall_dc

    if-eqz v0, :cond_ab

    .line 3003
    :try_start_98
    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->skipField()Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 3004
    move-object v1, v12

    move-object v5, v13

    move-object v7, v14

    goto/16 :goto_8

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    :catchall_a3
    move-exception v0

    move-object v1, v14

    move-object v14, v7

    move-object v7, v1

    move-object v6, v5

    move-object v1, v12

    goto/16 :goto_8e9

    .line 3007
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "extension":Ljava/lang/Object;
    :cond_ab
    if-nez v13, :cond_b2

    .line 3008
    invoke-virtual {v5, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b1
    .catchall {:try_start_98 .. :try_end_b1} :catchall_a3

    move-object v13, v0

    .line 3011
    :cond_b2
    :try_start_b2
    invoke-virtual {v5, v13, v7, v11}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_dc

    if-eqz v0, :cond_bd

    .line 3013
    move-object v1, v12

    move-object v5, v13

    move-object v7, v14

    goto/16 :goto_8

    .line 3412
    :cond_bd
    iget v0, v12, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v13

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .local v4, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_c0
    iget v1, v12, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v1, :cond_d4

    .line 3413
    iget-object v1, v12, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v1, v0

    .line 3414
    move-object/from16 v6, p3

    move-object v1, v12

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    move-object v12, v5

    add-int/lit8 v0, v0, 0x1

    move-object v12, v1

    goto :goto_c0

    :cond_d4
    move-object v1, v12

    move-object v12, v5

    .line 3417
    .end local v0    # "i":I
    if-eqz v4, :cond_db

    .line 3418
    invoke-virtual {v12, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3017
    :cond_db
    return-void

    .line 3412
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_dc
    move-exception v0

    move-object v1, v12

    move-object v12, v5

    goto/16 :goto_2e8

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_e1
    move-exception v0

    move-object v13, v5

    move-object v14, v7

    move-object v1, v12

    move-object/from16 v7, p4

    move-object v12, v6

    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    move-object v5, v13

    goto/16 :goto_8f3

    .line 3019
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_ee
    move-object/from16 v12, p1

    move-object/from16 v2, p3

    move-object v13, v5

    move-object v14, v7

    move-object/from16 v7, p4

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_f6
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3
    :try_end_fa
    .catchall {:try_start_f6 .. :try_end_fa} :catchall_8e4

    move v15, v3

    .line 3022
    .local v15, "typeAndOffset":I
    :try_start_fb
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v0
    :try_end_ff
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_fb .. :try_end_ff} :catch_885
    .catchall {:try_start_fb .. :try_end_ff} :catchall_8e4

    packed-switch v0, :pswitch_data_914

    .line 3384
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    if-nez v13, :cond_856

    .line 3385
    :try_start_109
    invoke-virtual {v12, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_10d
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_109 .. :try_end_10d} :catch_852
    .catchall {:try_start_109 .. :try_end_10d} :catchall_84f

    goto/16 :goto_854

    .line 3375
    :pswitch_10f
    nop

    .line 3376
    :try_start_110
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3377
    .local v0, "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    nop

    .line 3378
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3377
    invoke-interface {v7, v0, v3, v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3379
    invoke-direct {v1, v2, v9, v10, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3380
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3369
    .end local v0    # "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :pswitch_128
    nop

    .line 3370
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3369
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3371
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3372
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3364
    :pswitch_142
    nop

    .line 3365
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3364
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3366
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3367
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3359
    :pswitch_15c
    nop

    .line 3360
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3359
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3361
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3362
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3354
    :pswitch_176
    nop

    .line 3355
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3354
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3356
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3357
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3341
    :pswitch_190
    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readEnum()I

    move-result v0

    .line 3342
    .local v0, "enumValue":I
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 3343
    .local v3, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    if-eqz v3, :cond_1ad

    invoke-interface {v3, v0}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_1a1

    goto :goto_1ad

    .line 3347
    :cond_1a1
    nop

    .line 3348
    invoke-static {v2, v9, v0, v13, v12}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    .line 3351
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v6, v14

    move-object v14, v7

    move-object v7, v6

    move-object v6, v12

    goto/16 :goto_87c

    .line 3344
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_1ad
    :goto_1ad
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3345
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3335
    .end local v0    # "enumValue":I
    .end local v3    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    :pswitch_1c2
    nop

    .line 3336
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3335
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3337
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3338
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3331
    :pswitch_1dc
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3332
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3333
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3323
    :pswitch_1f1
    nop

    .line 3324
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3325
    .local v0, "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    nop

    .line 3326
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3325
    invoke-interface {v7, v0, v3, v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3327
    invoke-direct {v1, v2, v9, v10, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3328
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3318
    .end local v0    # "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :pswitch_20a
    invoke-direct {v1, v2, v15, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;)V

    .line 3319
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3320
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3313
    :pswitch_217
    nop

    .line 3314
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 3313
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3315
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3316
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3308
    :pswitch_231
    nop

    .line 3309
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3308
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3310
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3311
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3303
    :pswitch_24b
    nop

    .line 3304
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3303
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3305
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3306
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3298
    :pswitch_265
    nop

    .line 3299
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3298
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3300
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3301
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3293
    :pswitch_27f
    nop

    .line 3294
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3293
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3295
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3296
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3288
    :pswitch_299
    nop

    .line 3289
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3288
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3290
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3291
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3283
    :pswitch_2b3
    nop

    .line 3284
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 3283
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3285
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3286
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3278
    :pswitch_2cd
    nop

    .line 3279
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDouble()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 3278
    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3280
    invoke-direct {v1, v2, v9, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V
    :try_end_2e0
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_110 .. :try_end_2e0} :catch_2ed
    .catchall {:try_start_110 .. :try_end_2e0} :catchall_2e7

    .line 3281
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_84c

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_2e7
    move-exception v0

    :goto_2e8
    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    goto/16 :goto_8e8

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_2ed
    move-exception v0

    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    goto/16 :goto_889

    .line 3275
    :pswitch_2f3
    :try_start_2f3
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v4
    :try_end_2f7
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2f3 .. :try_end_2f7} :catch_318
    .catchall {:try_start_2f3 .. :try_end_2f7} :catchall_311

    move-object v6, v7

    move v3, v10

    move-object v5, v14

    .end local v10    # "pos":I
    .local v3, "pos":I
    :try_start_2fa
    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeMap(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/Reader;)V
    :try_end_2fd
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2fa .. :try_end_2fd} :catch_305
    .catchall {:try_start_2fa .. :try_end_2fd} :catchall_311

    .line 3276
    .end local v3    # "pos":I
    .restart local v10    # "pos":I
    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3393
    .end local v10    # "pos":I
    .restart local v3    # "pos":I
    :catch_305
    move-exception v0

    move v10, v3

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object/from16 v7, p5

    move-object v6, v12

    move-object v5, v13

    .end local v3    # "pos":I
    .restart local v10    # "pos":I
    goto/16 :goto_88b

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_311
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    goto/16 :goto_60f

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_318
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    goto/16 :goto_615

    .line 3266
    :pswitch_31f
    nop

    .line 3268
    :try_start_320
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 3270
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v6
    :try_end_328
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_320 .. :try_end_328} :catch_356
    .catchall {:try_start_320 .. :try_end_328} :catchall_34a

    .line 3266
    move-object/from16 v2, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p5

    :try_start_32e
    invoke-direct/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->readGroupList(Ljava/lang/Object;JLandroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_331
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_32e .. :try_end_331} :catch_341
    .catchall {:try_start_32e .. :try_end_331} :catchall_338

    move-object v7, v1

    move-object v14, v5

    .line 3272
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_338
    move-exception v0

    move-object v7, v1

    move-object v14, v5

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_341
    move-exception v0

    move-object v7, v1

    move-object v14, v5

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_88b

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_34a
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v7, v1

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_356
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v7, v1

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_88b

    .line 3261
    :pswitch_362
    move-object v14, v7

    move-object v7, v1

    :try_start_364
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3262
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3261
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    .line 3263
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3257
    :pswitch_376
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3258
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3257
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    .line 3259
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3253
    :pswitch_38a
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3254
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3253
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    .line 3255
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3249
    :pswitch_39e
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3250
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3249
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_3ad
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_364 .. :try_end_3ad} :catch_5e8
    .catchall {:try_start_364 .. :try_end_3ad} :catchall_5e0

    .line 3251
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3235
    :pswitch_3b2
    move-object v14, v7

    move-object v7, v1

    :try_start_3b4
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3236
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3237
    .local v3, "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v14, v3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3238
    nop

    .line 3243
    invoke-direct {v7, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_3c6
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3b4 .. :try_end_3c6} :catch_3fc
    .catchall {:try_start_3b4 .. :try_end_3c6} :catchall_3f3

    .line 3239
    move-object v1, v2

    move v2, v9

    move-object v6, v12

    move-object v5, v13

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v2, "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_3ca
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3ce
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3ca .. :try_end_3ce} :catch_3e5
    .catchall {:try_start_3ca .. :try_end_3ce} :catchall_3dc

    move/from16 v16, v2

    move-object v2, v1

    move/from16 v1, v16

    .end local v2    # "number":I
    .local v1, "number":I
    move-object v5, v0

    .line 3246
    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_87c

    .line 3412
    .end local v1    # "number":I
    .end local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_3dc
    move-exception v0

    move-object v2, v1

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v2    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_3e5
    move-exception v0

    move/from16 v16, v2

    move-object v2, v1

    move/from16 v1, v16

    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v2    # "number":I
    .restart local v1    # "number":I
    goto/16 :goto_88b

    .line 3412
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_3f3
    move-exception v0

    move-object v5, v13

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_8f3

    .line 3393
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v15    # "typeAndOffset":I
    :catch_3fc
    move-exception v0

    move v1, v9

    move-object v5, v13

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_88b

    .line 3230
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_406
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_40a
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3231
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3230
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    .line 3232
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3226
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_420
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3227
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3226
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    .line 3228
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3222
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_43a
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3223
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3222
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    .line 3224
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3218
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_454
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3219
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3218
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    .line 3220
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3214
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_46e
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3215
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3214
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    .line 3216
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3210
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_488
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3211
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3210
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    .line 3212
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3206
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_4a2
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3207
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3206
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    .line 3208
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3202
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_4bc
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3203
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3202
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    .line 3204
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3198
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_4d6
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3199
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3198
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    .line 3200
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3194
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_4f0
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3195
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3194
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    .line 3196
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3190
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_50a
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3191
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3190
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    .line 3192
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3186
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_524
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3187
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3186
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    .line 3188
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3182
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_53e
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3183
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3182
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_54f
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_40a .. :try_end_54f} :catch_560
    .catchall {:try_start_40a .. :try_end_54f} :catchall_558

    .line 3184
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3412
    .end local v1    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_558
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v1    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_560
    move-exception v0

    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_88b

    .line 3168
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_569
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_56d
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3169
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3170
    .restart local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v14, v3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3171
    nop

    .line 3176
    invoke-direct {v7, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_57f
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_56d .. :try_end_57f} :catch_5ad
    .catchall {:try_start_56d .. :try_end_57f} :catchall_5a3

    .line 3172
    move-object v6, v2

    move v2, v1

    move-object v1, v6

    move-object/from16 v6, p1

    .end local v1    # "number":I
    .restart local v2    # "number":I
    :try_start_584
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_588
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_584 .. :try_end_588} :catch_599
    .catchall {:try_start_584 .. :try_end_588} :catchall_593

    move v9, v2

    move-object v13, v5

    move-object v12, v6

    move-object v2, v1

    .end local v2    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v5, v0

    .line 3179
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v1, v7

    move-object v6, v12

    move-object/from16 v7, p5

    goto/16 :goto_87c

    .line 3412
    .end local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_593
    move-exception v0

    move-object v2, v1

    move-object v13, v5

    move-object v12, v6

    move-object v1, v7

    goto :goto_5a9

    .line 3393
    .restart local v2    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_599
    move-exception v0

    move v9, v2

    move-object v13, v5

    move-object v12, v6

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v2    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_88b

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v15    # "typeAndOffset":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_5a3
    move-exception v0

    move-object/from16 v12, p1

    move-object v13, v5

    move-object v1, v7

    move-object v6, v12

    :goto_5a9
    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v1    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_5ad
    move-exception v0

    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object v6, v12

    move-object/from16 v7, p5

    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_88b

    .line 3163
    :pswitch_5b8
    move-object v14, v7

    move-object v7, v1

    :try_start_5ba
    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3164
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3163
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    .line 3165
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3159
    :pswitch_5cc
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3160
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3159
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytesList(Ljava/util/List;)V
    :try_end_5db
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_5ba .. :try_end_5db} :catch_5e8
    .catchall {:try_start_5ba .. :try_end_5db} :catchall_5e0

    .line 3161
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_84c

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_5e0
    move-exception v0

    move-object v1, v7

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_8f3

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_5e8
    move-exception v0

    move-object v1, v7

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_88b

    .line 3150
    :pswitch_5f0
    move-object v14, v7

    move-object v7, v1

    .line 3154
    :try_start_5f2
    invoke-direct {v7, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v5
    :try_end_5f6
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_5f2 .. :try_end_5f6} :catch_613
    .catchall {:try_start_5f2 .. :try_end_5f6} :catchall_60d

    .line 3150
    move-object/from16 v6, p5

    move-object v1, v7

    move-object v4, v14

    move v3, v15

    .end local v15    # "typeAndOffset":I
    .local v3, "typeAndOffset":I
    :try_start_5fb
    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->readMessageList(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_5fe
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_5fb .. :try_end_5fe} :catch_605
    .catchall {:try_start_5fb .. :try_end_5fe} :catchall_601

    move-object v7, v6

    .line 3156
    .end local v3    # "typeAndOffset":I
    .restart local v15    # "typeAndOffset":I
    goto/16 :goto_84c

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_601
    move-exception v0

    move-object v14, v4

    goto/16 :goto_8e7

    .line 3393
    .restart local v3    # "typeAndOffset":I
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :catch_605
    move-exception v0

    move v15, v3

    move-object v14, v4

    move-object v7, v6

    move-object v6, v12

    move-object v5, v13

    .end local v3    # "typeAndOffset":I
    .restart local v15    # "typeAndOffset":I
    goto/16 :goto_88b

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_60d
    move-exception v0

    move-object v1, v7

    :goto_60f
    move-object/from16 v7, p5

    goto/16 :goto_8e8

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_613
    move-exception v0

    move-object v1, v7

    :goto_615
    move-object/from16 v7, p5

    goto/16 :goto_889

    .line 3146
    :pswitch_619
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    :try_start_61e
    invoke-direct {v1, v2, v15, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->readStringList(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;)V

    .line 3147
    goto/16 :goto_84c

    .line 3142
    :pswitch_623
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3143
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3142
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    .line 3144
    goto/16 :goto_84c

    .line 3138
    :pswitch_637
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3139
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3138
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    .line 3140
    goto/16 :goto_84c

    .line 3134
    :pswitch_64b
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3135
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3134
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    .line 3136
    goto/16 :goto_84c

    .line 3130
    :pswitch_65f
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3131
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3130
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    .line 3132
    goto/16 :goto_84c

    .line 3126
    :pswitch_673
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3127
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3126
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    .line 3128
    goto/16 :goto_84c

    .line 3122
    :pswitch_687
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3123
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3122
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    .line 3124
    goto/16 :goto_84c

    .line 3118
    :pswitch_69b
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3119
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3118
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    .line 3120
    goto/16 :goto_84c

    .line 3114
    :pswitch_6af
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 3115
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3114
    invoke-interface {v14, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    .line 3116
    goto/16 :goto_84c

    .line 3107
    :pswitch_6c3
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3108
    .restart local v0    # "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    nop

    .line 3109
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3108
    invoke-interface {v14, v0, v3, v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3110
    invoke-direct {v1, v2, v10, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 3111
    goto/16 :goto_84c

    .line 3102
    .end local v0    # "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :pswitch_6db
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3103
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3104
    goto/16 :goto_84c

    .line 3098
    :pswitch_6f0
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3099
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3100
    goto/16 :goto_84c

    .line 3094
    :pswitch_705
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3095
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3096
    goto/16 :goto_84c

    .line 3090
    :pswitch_71a
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3091
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3092
    goto/16 :goto_84c

    .line 3077
    :pswitch_72f
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readEnum()I

    move-result v0

    .line 3078
    .local v0, "enumValue":I
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 3079
    .local v3, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    if-eqz v3, :cond_74e

    invoke-interface {v3, v0}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_745

    goto :goto_74e

    .line 3083
    :cond_745
    nop

    .line 3084
    invoke-static {v2, v9, v0, v13, v12}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    .line 3087
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v6, v12

    goto/16 :goto_87c

    .line 3080
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_74e
    :goto_74e
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v4

    invoke-static {v2, v4, v5, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3081
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_84c

    .line 3072
    .end local v0    # "enumValue":I
    .end local v3    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    :pswitch_75a
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3073
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3074
    goto/16 :goto_84c

    .line 3068
    :pswitch_76f
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3069
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3070
    goto/16 :goto_84c

    .line 3061
    :pswitch_784
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3062
    .local v0, "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    nop

    .line 3063
    invoke-direct {v1, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3062
    invoke-interface {v14, v0, v3, v7}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3064
    invoke-direct {v1, v2, v10, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 3065
    goto/16 :goto_84c

    .line 3056
    .end local v0    # "current":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :pswitch_79c
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v15, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;)V

    .line 3057
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3058
    goto/16 :goto_84c

    .line 3052
    :pswitch_7a9
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBool()Z

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 3053
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3054
    goto/16 :goto_84c

    .line 3048
    :pswitch_7be
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3049
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3050
    goto/16 :goto_84c

    .line 3044
    :pswitch_7d3
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3045
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3046
    goto/16 :goto_84c

    .line 3040
    :pswitch_7e8
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3041
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3042
    goto :goto_84c

    .line 3036
    :pswitch_7fc
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3037
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3038
    goto :goto_84c

    .line 3032
    :pswitch_810
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3033
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3034
    goto :goto_84c

    .line 3028
    :pswitch_824
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloat()F

    move-result v0

    invoke-static {v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 3029
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3030
    goto :goto_84c

    .line 3024
    :pswitch_838
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDouble()D

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 3025
    invoke-direct {v1, v2, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V
    :try_end_84b
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_61e .. :try_end_84b} :catch_852
    .catchall {:try_start_61e .. :try_end_84b} :catchall_84f

    .line 3026
    nop

    .line 3409
    :goto_84c
    move-object v6, v12

    move-object v5, v13

    goto :goto_87c

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_84f
    move-exception v0

    goto/16 :goto_8e8

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_852
    move-exception v0

    goto :goto_889

    .line 3385
    :goto_854
    move-object v5, v0

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto :goto_857

    .line 3384
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_856
    move-object v5, v13

    .line 3387
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_857
    :try_start_857
    invoke-virtual {v12, v5, v14, v11}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_85b
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_857 .. :try_end_85b} :catch_882
    .catchall {:try_start_857 .. :try_end_85b} :catchall_87e

    if-nez v0, :cond_87b

    .line 3412
    iget v0, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_860
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v3, :cond_874

    .line 3413
    iget-object v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v0

    .line 3414
    move-object/from16 v6, p3

    move-object v5, v12

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    move-object v12, v6

    goto :goto_860

    :cond_874
    move-object v6, v12

    .line 3417
    .end local v0    # "i":I
    if-eqz v4, :cond_87a

    .line 3418
    invoke-virtual {v6, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3389
    :cond_87a
    return-void

    .line 3387
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_87b
    move-object v6, v12

    .line 3409
    :goto_87c
    goto/16 :goto_8e0

    .line 3412
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_87e
    move-exception v0

    move-object v6, v12

    goto/16 :goto_8f3

    .line 3393
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_882
    move-exception v0

    move-object v6, v12

    goto :goto_88b

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catch_885
    move-exception v0

    move-object v6, v14

    move-object v14, v7

    move-object v7, v6

    :goto_889
    move-object v6, v12

    move-object v5, v13

    .line 3396
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_88b
    :try_start_88b
    invoke-virtual {v6, v14}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Landroid/net/http/internal/com/google/protobuf/Reader;)Z

    move-result v3

    if-eqz v3, :cond_8b5

    .line 3397
    invoke-interface {v14}, Landroid/net/http/internal/com/google/protobuf/Reader;->skipField()Z

    move-result v3
    :try_end_895
    .catchall {:try_start_88b .. :try_end_895} :catchall_8e2

    if-nez v3, :cond_8e0

    .line 3412
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v11, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v11, "i":I
    :goto_89b
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v11, v3, :cond_8af

    .line 3413
    iget-object v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v11

    .line 3414
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    move-object v6, v5

    add-int/lit8 v11, v11, 0x1

    goto :goto_89b

    .line 3417
    .end local v11    # "i":I
    :cond_8af
    if-eqz v4, :cond_8b4

    .line 3418
    invoke-virtual {v6, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3398
    :cond_8b4
    return-void

    .line 3401
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_8b5
    if-nez v5, :cond_8bc

    .line 3402
    :try_start_8b7
    invoke-virtual {v6, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    .line 3404
    :cond_8bc
    invoke-virtual {v6, v5, v14, v11}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)Z

    move-result v3
    :try_end_8c0
    .catchall {:try_start_8b7 .. :try_end_8c0} :catchall_8e2

    if-nez v3, :cond_8e0

    .line 3412
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v11, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v11    # "i":I
    :goto_8c6
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v11, v3, :cond_8da

    .line 3413
    iget-object v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v11

    .line 3414
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    move-object v6, v5

    add-int/lit8 v11, v11, 0x1

    goto :goto_8c6

    .line 3417
    .end local v11    # "i":I
    :cond_8da
    if-eqz v4, :cond_8df

    .line 3418
    invoke-virtual {v6, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3406
    :cond_8df
    return-void

    .line 3410
    .end local v0    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_8e0
    :goto_8e0
    goto/16 :goto_8

    .line 3412
    :catchall_8e2
    move-exception v0

    goto :goto_8f3

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_8e4
    move-exception v0

    move-object v6, v14

    move-object v14, v7

    :goto_8e7
    move-object v7, v6

    :goto_8e8
    move-object v6, v12

    :goto_8e9
    move-object v5, v13

    goto :goto_8f3

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_8eb
    move-exception v0

    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v13, v5

    :goto_8f3
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v9, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v9, "i":I
    :goto_8f7
    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v9, v3, :cond_90d

    .line 3413
    iget-object v3, v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v9

    .line 3414
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3412
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p0

    move-object v6, v5

    goto :goto_8f7

    :cond_90d
    move-object v5, v6

    .line 3417
    .end local v9    # "i":I
    if-eqz v4, :cond_913

    .line 3418
    invoke-virtual {v5, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3420
    :cond_913
    throw v0

    :pswitch_data_914
    .packed-switch 0x0
        :pswitch_838
        :pswitch_824
        :pswitch_810
        :pswitch_7fc
        :pswitch_7e8
        :pswitch_7d3
        :pswitch_7be
        :pswitch_7a9
        :pswitch_79c
        :pswitch_784
        :pswitch_76f
        :pswitch_75a
        :pswitch_72f
        :pswitch_71a
        :pswitch_705
        :pswitch_6f0
        :pswitch_6db
        :pswitch_6c3
        :pswitch_6af
        :pswitch_69b
        :pswitch_687
        :pswitch_673
        :pswitch_65f
        :pswitch_64b
        :pswitch_637
        :pswitch_623
        :pswitch_619
        :pswitch_5f0
        :pswitch_5cc
        :pswitch_5b8
        :pswitch_569
        :pswitch_53e
        :pswitch_524
        :pswitch_50a
        :pswitch_4f0
        :pswitch_4d6
        :pswitch_4bc
        :pswitch_4a2
        :pswitch_488
        :pswitch_46e
        :pswitch_454
        :pswitch_43a
        :pswitch_420
        :pswitch_406
        :pswitch_3b2
        :pswitch_39e
        :pswitch_38a
        :pswitch_376
        :pswitch_362
        :pswitch_31f
        :pswitch_2f3
        :pswitch_2cd
        :pswitch_2b3
        :pswitch_299
        :pswitch_27f
        :pswitch_265
        :pswitch_24b
        :pswitch_231
        :pswitch_217
        :pswitch_20a
        :pswitch_1f1
        :pswitch_1dc
        :pswitch_1c2
        :pswitch_190
        :pswitch_176
        :pswitch_15c
        :pswitch_142
        :pswitch_128
        :pswitch_10f
    .end packed-switch
.end method

.method private final blacklist mergeMap(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/Reader;)V
    .registers 11
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "pos"    # I
    .param p3, "mapDefaultEntry"    # Ljava/lang/Object;
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p5, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4396
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4397
    .local v0, "offset":J
    invoke-static {p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 4402
    .local v2, "mapField":Ljava/lang/Object;
    nop

    .line 4405
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 4402
    if-nez v2, :cond_19

    .line 4403
    invoke-interface {v3, p3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4404
    invoke-static {p1, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_2e

    .line 4405
    :cond_19
    invoke-interface {v3, v2}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 4406
    move-object v3, v2

    .line 4407
    .local v3, "oldMapField":Ljava/lang/Object;
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v4, p3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4408
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v4, v2, v3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4409
    invoke-static {p1, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4411
    .end local v3    # "oldMapField":Ljava/lang/Object;
    :cond_2e
    :goto_2e
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 4412
    invoke-interface {v3, v2}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 4413
    invoke-interface {v4, p3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v4

    .line 4411
    invoke-interface {p5, v3, v4, p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->readMap(Ljava/util/Map;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 4415
    return-void
.end method

.method private blacklist mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 12
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1387
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "targetParent":Ljava/lang/Object;, "TT;"
    .local p2, "sourceParent":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1388
    return-void

    .line 1391
    :cond_7
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1392
    .local v0, "typeAndOffset":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1394
    .local v1, "offset":J
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 1395
    .local v3, "source":Ljava/lang/Object;
    if-eqz v3, :cond_5a

    .line 1400
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v4

    .line 1401
    .local v4, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 1402
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d

    .line 1404
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_39

    .line 1407
    :cond_2d
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1408
    .local v5, "copyOfSource":Ljava/lang/Object;
    invoke-interface {v4, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1409
    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1411
    .end local v5    # "copyOfSource":Ljava/lang/Object;
    :goto_39
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 1412
    return-void

    .line 1416
    :cond_3d
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1417
    .local v5, "target":Ljava/lang/Object;
    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_56

    .line 1418
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v6

    .line 1419
    .local v6, "newInstance":Ljava/lang/Object;
    invoke-interface {v4, v6, v5}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1420
    sget-object v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, p1, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1421
    move-object v5, v6

    .line 1423
    .end local v6    # "newInstance":Ljava/lang/Object;
    :cond_56
    invoke-interface {v4, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1424
    return-void

    .line 1396
    .end local v4    # "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    .end local v5    # "target":Ljava/lang/Object;
    :cond_5a
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Source subfield "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1397
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is present but null: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private blacklist mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 12
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1427
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "targetParent":Ljava/lang/Object;, "TT;"
    .local p2, "sourceParent":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v0

    .line 1428
    .local v0, "number":I
    invoke-direct {p0, p2, v0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_b

    .line 1429
    return-void

    .line 1432
    :cond_b
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1433
    .local v1, "offset":J
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 1434
    .local v3, "source":Ljava/lang/Object;
    if-eqz v3, :cond_5e

    .line 1439
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v4

    .line 1440
    .local v4, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_41

    .line 1441
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_31

    .line 1443
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_3d

    .line 1446
    :cond_31
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1447
    .local v5, "copyOfSource":Ljava/lang/Object;
    invoke-interface {v4, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1448
    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1450
    .end local v5    # "copyOfSource":Ljava/lang/Object;
    :goto_3d
    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 1451
    return-void

    .line 1455
    :cond_41
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1456
    .local v5, "target":Ljava/lang/Object;
    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5a

    .line 1457
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v6

    .line 1458
    .local v6, "newInstance":Ljava/lang/Object;
    invoke-interface {v4, v6, v5}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1459
    sget-object v7, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, p1, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1460
    move-object v5, v6

    .line 1462
    .end local v6    # "newInstance":Ljava/lang/Object;
    :cond_5a
    invoke-interface {v4, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1463
    return-void

    .line 1435
    .end local v4    # "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    .end local v5    # "target":Ljava/lang/Object;
    :cond_5e
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Source subfield "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1436
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is present but null: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private blacklist mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 10
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1204
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1205
    .local v0, "typeAndOffset":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1206
    .local v1, "offset":J
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 1208
    .local v3, "number":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v4

    packed-switch v4, :pswitch_data_174

    goto/16 :goto_173

    .line 1379
    :pswitch_15
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1380
    goto/16 :goto_173

    .line 1373
    :pswitch_1a
    invoke-direct {p0, p2, v3, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1374
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1375
    invoke-direct {p0, p1, v3, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_173

    .line 1364
    :pswitch_2c
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1365
    goto/16 :goto_173

    .line 1357
    :pswitch_31
    invoke-direct {p0, p2, v3, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1358
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1359
    invoke-direct {p0, p1, v3, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_173

    .line 1346
    :pswitch_43
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-static {v4, p1, p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->mergeMap(Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V

    .line 1347
    goto/16 :goto_173

    .line 1343
    :pswitch_4a
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    invoke-interface {v4, p1, p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V

    .line 1344
    goto/16 :goto_173

    .line 1309
    :pswitch_51
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1310
    goto/16 :goto_173

    .line 1303
    :pswitch_56
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1304
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1305
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1297
    :pswitch_68
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1298
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1299
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1291
    :pswitch_7a
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1292
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1293
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1285
    :pswitch_8c
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1286
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1287
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1279
    :pswitch_9e
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1280
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1281
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1273
    :pswitch_b0
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1274
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1275
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1267
    :pswitch_c2
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1268
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1269
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1264
    :pswitch_d4
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1265
    goto/16 :goto_173

    .line 1258
    :pswitch_d9
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1259
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1260
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1252
    :pswitch_eb
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1253
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 1254
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_173

    .line 1246
    :pswitch_fd
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1247
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1248
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1240
    :pswitch_10e
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1241
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1242
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1234
    :pswitch_11f
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1235
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1236
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1228
    :pswitch_130
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1229
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1230
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1222
    :pswitch_141
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1223
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1224
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1216
    :pswitch_152
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1217
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 1218
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_173

    .line 1210
    :pswitch_163
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_173

    .line 1211
    invoke-static {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 1212
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 1384
    :cond_173
    :goto_173
    return-void

    :pswitch_data_174
    .packed-switch 0x0
        :pswitch_163
        :pswitch_152
        :pswitch_141
        :pswitch_130
        :pswitch_11f
        :pswitch_10e
        :pswitch_fd
        :pswitch_eb
        :pswitch_d9
        :pswitch_d4
        :pswitch_c2
        :pswitch_b0
        :pswitch_9e
        :pswitch_8c
        :pswitch_7a
        :pswitch_68
        :pswitch_56
        :pswitch_51
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_43
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_31
        :pswitch_2c
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_15
    .end packed-switch
.end method

.method private blacklist mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 8
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4246
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 4247
    .local v0, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 4250
    .local v1, "offset":J
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_17

    .line 4251
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 4255
    :cond_17
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 4256
    .local v3, "current":Ljava/lang/Object;
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 4257
    return-object v3

    .line 4261
    :cond_24
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 4262
    .local v4, "newMessage":Ljava/lang/Object;
    if-eqz v3, :cond_2d

    .line 4263
    invoke-interface {v0, v4, v3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4265
    :cond_2d
    return-object v4
.end method

.method private blacklist mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 8
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4274
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 4277
    .local v0, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_f

    .line 4278
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 4282
    :cond_f
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 4283
    .local v1, "current":Ljava/lang/Object;
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 4284
    return-object v1

    .line 4288
    :cond_24
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v2

    .line 4289
    .local v2, "newMessage":Ljava/lang/Object;
    if-eqz v1, :cond_2d

    .line 4290
    invoke-interface {v0, v2, v1}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4292
    :cond_2d
    return-object v2
.end method

.method static blacklist newSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/MessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;
    .registers 14
    .param p1, "messageInfo"    # Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .param p2, "newInstanceSchema"    # Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .param p3, "listFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .param p6, "mapFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/MessageInfo;",
            "Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;",
            "Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 223
    .local p0, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p4, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local p5, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;

    if-eqz v0, :cond_16

    .line 224
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .end local p2    # "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .end local p3    # "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .end local p4    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .end local p5    # "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .end local p6    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .local v2, "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .local v3, "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .local v4, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local v5, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .local v6, "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newSchemaForRawMessageInfo(Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    move-result-object p2

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    .end local v6    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .local v1, "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .local v2, "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .local v3, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local v4, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .local v5, "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    return-object p2

    .line 233
    .end local v1    # "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .end local v2    # "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .end local v3    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .end local v4    # "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .end local v5    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .restart local p2    # "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .restart local p3    # "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .restart local p4    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .restart local p5    # "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .restart local p6    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    :cond_16
    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .end local p2    # "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .end local p3    # "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .end local p4    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .end local p5    # "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .end local p6    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .restart local v1    # "newInstanceSchema":Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .restart local v2    # "listFieldSchema":Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .restart local v3    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .restart local v4    # "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    .restart local v5    # "mapFieldSchema":Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newSchemaForMessageInfo(Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    move-result-object p2

    return-object p2
.end method

.method static blacklist newSchemaForMessageInfo(Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;
    .registers 31
    .param p0, "messageInfo"    # Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;
    .param p1, "newInstanceSchema"    # Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .param p2, "listFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .param p5, "mapFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;",
            "Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;",
            "Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 629
    .local p3, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local p4, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->getFields()[Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    .line 632
    .local v0, "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    array-length v1, v0

    const/4 v2, 0x0

    if-nez v1, :cond_d

    .line 633
    const/4 v1, 0x0

    .line 634
    .local v1, "minFieldNumber":I
    const/4 v3, 0x0

    move v7, v1

    move v8, v3

    .local v3, "maxFieldNumber":I
    goto :goto_1e

    .line 636
    .end local v1    # "minFieldNumber":I
    .end local v3    # "maxFieldNumber":I
    :cond_d
    aget-object v1, v0, v2

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v1

    .line 637
    .restart local v1    # "minFieldNumber":I
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    aget-object v3, v0, v3

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v3

    move v7, v1

    move v8, v3

    .line 640
    .end local v1    # "minFieldNumber":I
    .local v7, "minFieldNumber":I
    .local v8, "maxFieldNumber":I
    :goto_1e
    array-length v1, v0

    .line 642
    .local v1, "numEntries":I
    mul-int/lit8 v3, v1, 0x3

    new-array v5, v3, [I

    .line 643
    .local v5, "buffer":[I
    mul-int/lit8 v3, v1, 0x2

    new-array v6, v3, [Ljava/lang/Object;

    .line 645
    .local v6, "objects":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 646
    .local v3, "mapFieldCount":I
    const/4 v4, 0x0

    .line 647
    .local v4, "repeatedFieldCount":I
    array-length v9, v0

    move v10, v2

    :goto_2b
    const/16 v11, 0x31

    const/16 v12, 0x12

    if-ge v10, v9, :cond_57

    aget-object v13, v0, v10

    .line 648
    .local v13, "fi":Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    invoke-virtual {v13}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v14

    sget-object v15, Landroid/net/http/internal/com/google/protobuf/FieldType;->MAP:Landroid/net/http/internal/com/google/protobuf/FieldType;

    if-ne v14, v15, :cond_3e

    .line 649
    add-int/lit8 v3, v3, 0x1

    goto :goto_54

    .line 650
    :cond_3e
    invoke-virtual {v13}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v14

    invoke-virtual {v14}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v14

    if-lt v14, v12, :cond_54

    invoke-virtual {v13}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v12

    invoke-virtual {v12}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v12

    if-gt v12, v11, :cond_54

    .line 653
    add-int/lit8 v4, v4, 0x1

    .line 647
    .end local v13    # "fi":Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    :cond_54
    :goto_54
    add-int/lit8 v10, v10, 0x1

    goto :goto_2b

    .line 656
    :cond_57
    const/4 v9, 0x0

    if-lez v3, :cond_5d

    new-array v10, v3, [I

    goto :goto_5e

    :cond_5d
    move-object v10, v9

    .line 657
    .local v10, "mapFieldPositions":[I
    :goto_5e
    if-lez v4, :cond_62

    new-array v9, v4, [I

    .line 658
    .local v9, "repeatedFieldOffsets":[I
    :cond_62
    const/4 v3, 0x0

    .line 659
    const/4 v4, 0x0

    .line 661
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->getCheckInitialized()[I

    move-result-object v13

    .line 662
    .local v13, "checkInitialized":[I
    if-nez v13, :cond_6c

    .line 663
    sget-object v13, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 665
    :cond_6c
    const/4 v14, 0x0

    .line 667
    .local v14, "checkInitializedIndex":I
    const/4 v15, 0x0

    .line 668
    .local v15, "fieldIndex":I
    const/16 v16, 0x0

    move/from16 v19, v4

    move v4, v14

    move v14, v15

    move/from16 v15, v16

    .local v4, "checkInitializedIndex":I
    .local v14, "fieldIndex":I
    .local v15, "bufferIndex":I
    .local v19, "repeatedFieldCount":I
    :goto_76
    array-length v2, v0

    if-ge v14, v2, :cond_db

    .line 669
    aget-object v2, v0, v14

    .line 670
    .local v2, "fi":Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v11

    .line 674
    .local v11, "fieldNumber":I
    invoke-static {v2, v5, v15, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeFieldData(Landroid/net/http/internal/com/google/protobuf/FieldInfo;[II[Ljava/lang/Object;)V

    .line 677
    array-length v12, v13

    if-ge v4, v12, :cond_8e

    aget v12, v13, v4

    if-ne v12, v11, :cond_8e

    .line 679
    add-int/lit8 v12, v4, 0x1

    .end local v4    # "checkInitializedIndex":I
    .local v12, "checkInitializedIndex":I
    aput v15, v13, v4

    move v4, v12

    .line 682
    .end local v12    # "checkInitializedIndex":I
    .restart local v4    # "checkInitializedIndex":I
    :cond_8e
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v12

    move-object/from16 v20, v0

    .end local v0    # "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .local v20, "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FieldType;->MAP:Landroid/net/http/internal/com/google/protobuf/FieldType;

    if-ne v12, v0, :cond_a0

    .line 683
    add-int/lit8 v0, v3, 0x1

    .end local v3    # "mapFieldCount":I
    .local v0, "mapFieldCount":I
    aput v15, v10, v3

    move v3, v0

    move-object/from16 v21, v13

    goto :goto_cc

    .line 684
    .end local v0    # "mapFieldCount":I
    .restart local v3    # "mapFieldCount":I
    :cond_a0
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v0

    const/16 v12, 0x12

    if-lt v0, v12, :cond_ca

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v0

    const/16 v12, 0x31

    if-gt v0, v12, :cond_ca

    .line 687
    add-int/lit8 v0, v19, 0x1

    .line 688
    .end local v19    # "repeatedFieldCount":I
    .local v0, "repeatedFieldCount":I
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getField()Ljava/lang/reflect/Field;

    move-result-object v17

    move-object/from16 v21, v13

    .end local v13    # "checkInitialized":[I
    .local v21, "checkInitialized":[I
    invoke-static/range {v17 .. v17}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v12

    long-to-int v12, v12

    aput v12, v9, v19

    move/from16 v19, v0

    goto :goto_cc

    .line 684
    .end local v0    # "repeatedFieldCount":I
    .end local v21    # "checkInitialized":[I
    .restart local v13    # "checkInitialized":[I
    .restart local v19    # "repeatedFieldCount":I
    :cond_ca
    move-object/from16 v21, v13

    .line 691
    .end local v13    # "checkInitialized":[I
    .restart local v21    # "checkInitialized":[I
    :goto_cc
    nop

    .end local v2    # "fi":Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .end local v11    # "fieldNumber":I
    add-int/lit8 v14, v14, 0x1

    .line 668
    add-int/lit8 v15, v15, 0x3

    move-object/from16 v0, v20

    move-object/from16 v13, v21

    const/4 v2, 0x0

    const/16 v11, 0x31

    const/16 v12, 0x12

    goto :goto_76

    .end local v20    # "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .end local v21    # "checkInitialized":[I
    .local v0, "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .restart local v13    # "checkInitialized":[I
    :cond_db
    move-object/from16 v20, v0

    move-object/from16 v21, v13

    .line 694
    .end local v0    # "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .end local v13    # "checkInitialized":[I
    .end local v15    # "bufferIndex":I
    .restart local v20    # "fis":[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .restart local v21    # "checkInitialized":[I
    if-nez v10, :cond_e5

    .line 695
    sget-object v10, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move-object v0, v10

    goto :goto_e6

    .line 694
    :cond_e5
    move-object v0, v10

    .line 697
    .end local v10    # "mapFieldPositions":[I
    .local v0, "mapFieldPositions":[I
    :goto_e6
    if-nez v9, :cond_ec

    .line 698
    sget-object v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move-object v2, v9

    goto :goto_ed

    .line 697
    :cond_ec
    move-object v2, v9

    .line 700
    .end local v9    # "repeatedFieldOffsets":[I
    .local v2, "repeatedFieldOffsets":[I
    :goto_ed
    move-object/from16 v13, v21

    .end local v21    # "checkInitialized":[I
    .restart local v13    # "checkInitialized":[I
    array-length v9, v13

    array-length v10, v0

    add-int/2addr v9, v10

    array-length v10, v2

    add-int/2addr v9, v10

    .line 703
    .local v9, "combinedLength":I
    if-lez v9, :cond_10b

    .line 704
    new-array v10, v9, [I

    .line 705
    .local v10, "combined":[I
    array-length v11, v13

    const/4 v12, 0x0

    invoke-static {v13, v12, v10, v12, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 706
    array-length v11, v13

    array-length v15, v0

    invoke-static {v0, v12, v10, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 708
    array-length v11, v13

    array-length v15, v0

    add-int/2addr v11, v15

    array-length v15, v2

    invoke-static {v2, v12, v10, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v11, v10

    goto :goto_10e

    .line 715
    .end local v10    # "combined":[I
    :cond_10b
    sget-object v10, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move-object v11, v10

    .line 718
    .local v11, "combined":[I
    :goto_10e
    move v10, v4

    .end local v4    # "checkInitializedIndex":I
    .local v10, "checkInitializedIndex":I
    new-instance v4, Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    .line 723
    move v12, v9

    .end local v9    # "combinedLength":I
    .local v12, "combinedLength":I
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v9

    move v15, v12

    .end local v12    # "combinedLength":I
    .local v15, "combinedLength":I
    array-length v12, v13

    move/from16 v21, v1

    .end local v1    # "numEntries":I
    .local v21, "numEntries":I
    array-length v1, v13

    move/from16 v16, v1

    array-length v1, v0

    add-int v1, v16, v1

    move/from16 v16, v10

    .end local v10    # "checkInitializedIndex":I
    .local v16, "checkInitializedIndex":I
    const/4 v10, 0x1

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move-object/from16 v24, v13

    move/from16 v23, v15

    move/from16 v22, v16

    move-object/from16 v15, p2

    move-object/from16 v16, p3

    move v13, v1

    move v1, v14

    move-object/from16 v14, p1

    .end local v13    # "checkInitialized":[I
    .end local v14    # "fieldIndex":I
    .end local v15    # "combinedLength":I
    .end local v16    # "checkInitializedIndex":I
    .local v1, "fieldIndex":I
    .local v22, "checkInitializedIndex":I
    .local v23, "combinedLength":I
    .local v24, "checkInitialized":[I
    invoke-direct/range {v4 .. v18}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILandroid/net/http/internal/com/google/protobuf/MessageLite;Z[IIILandroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)V

    .line 718
    return-object v4
.end method

.method static blacklist newSchemaForRawMessageInfo(Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;
    .registers 46
    .param p0, "messageInfo"    # Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;
    .param p1, "newInstanceSchema"    # Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;
    .param p2, "listFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .param p5, "mapFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;",
            "Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;",
            "Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 250
    .local p3, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<**>;"
    .local p4, "extensionSchema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<*>;"
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getStringInfo()Ljava/lang/String;

    move-result-object v0

    .line 251
    .local v0, "info":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 252
    .local v1, "length":I
    const/4 v2, 0x0

    .line 254
    .local v2, "i":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .local v3, "i":I
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 255
    .local v2, "next":I
    const v4, 0xd800

    if-lt v2, v4, :cond_2e

    .line 256
    and-int/lit16 v5, v2, 0x1fff

    .line 257
    .local v5, "result":I
    const/16 v6, 0xd

    .line 258
    .local v6, "shift":I
    :goto_18
    add-int/lit8 v7, v3, 0x1

    .end local v3    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move v2, v3

    if-lt v3, v4, :cond_29

    .line 259
    and-int/lit16 v3, v2, 0x1fff

    shl-int/2addr v3, v6

    or-int/2addr v5, v3

    .line 260
    add-int/lit8 v6, v6, 0xd

    move v3, v7

    goto :goto_18

    .line 262
    :cond_29
    shl-int v3, v2, v6

    or-int v2, v5, v3

    move v3, v7

    .line 264
    .end local v5    # "result":I
    .end local v6    # "shift":I
    .end local v7    # "i":I
    .restart local v3    # "i":I
    :cond_2e
    move v5, v2

    .line 266
    .local v5, "unusedFlags":I
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .local v6, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 267
    if-lt v2, v4, :cond_51

    .line 268
    and-int/lit16 v3, v2, 0x1fff

    .line 269
    .local v3, "result":I
    const/16 v7, 0xd

    .line 270
    .local v7, "shift":I
    :goto_3b
    add-int/lit8 v8, v6, 0x1

    .end local v6    # "i":I
    .local v8, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v2, v6

    if-lt v6, v4, :cond_4c

    .line 271
    and-int/lit16 v6, v2, 0x1fff

    shl-int/2addr v6, v7

    or-int/2addr v3, v6

    .line 272
    add-int/lit8 v7, v7, 0xd

    move v6, v8

    goto :goto_3b

    .line 274
    :cond_4c
    shl-int v6, v2, v7

    or-int v2, v3, v6

    move v6, v8

    .line 276
    .end local v3    # "result":I
    .end local v7    # "shift":I
    .end local v8    # "i":I
    .restart local v6    # "i":I
    :cond_51
    move v3, v2

    .line 288
    .local v3, "fieldCount":I
    if-nez v3, :cond_70

    .line 289
    const/4 v7, 0x0

    .line 290
    .local v7, "oneofCount":I
    const/4 v8, 0x0

    .line 291
    .local v8, "hasBitsCount":I
    const/4 v9, 0x0

    .line 292
    .local v9, "minFieldNumber":I
    const/4 v10, 0x0

    .line 293
    .local v10, "maxFieldNumber":I
    const/4 v11, 0x0

    .line 294
    .local v11, "numEntries":I
    const/4 v12, 0x0

    .line 295
    .local v12, "mapFieldCount":I
    const/4 v13, 0x0

    .line 296
    .local v13, "repeatedFieldCount":I
    const/4 v14, 0x0

    .line 297
    .local v14, "checkInitialized":I
    sget-object v15, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 298
    .local v15, "intArray":[I
    const/16 v16, 0x0

    move/from16 v24, v11

    move/from16 v25, v12

    move/from16 v26, v13

    move/from16 v17, v14

    move v12, v9

    move v13, v10

    move/from16 v9, v16

    move-object/from16 v16, v15

    .local v16, "objectsPosition":I
    goto/16 :goto_1a4

    .line 300
    .end local v7    # "oneofCount":I
    .end local v8    # "hasBitsCount":I
    .end local v9    # "minFieldNumber":I
    .end local v10    # "maxFieldNumber":I
    .end local v11    # "numEntries":I
    .end local v12    # "mapFieldCount":I
    .end local v13    # "repeatedFieldCount":I
    .end local v14    # "checkInitialized":I
    .end local v15    # "intArray":[I
    .end local v16    # "objectsPosition":I
    :cond_70
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 301
    if-lt v2, v4, :cond_92

    .line 302
    and-int/lit16 v6, v2, 0x1fff

    .line 303
    .local v6, "result":I
    const/16 v8, 0xd

    .line 304
    .local v8, "shift":I
    :goto_7c
    add-int/lit8 v9, v7, 0x1

    .end local v7    # "i":I
    .local v9, "i":I
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v2, v7

    if-lt v7, v4, :cond_8d

    .line 305
    and-int/lit16 v7, v2, 0x1fff

    shl-int/2addr v7, v8

    or-int/2addr v6, v7

    .line 306
    add-int/lit8 v8, v8, 0xd

    move v7, v9

    goto :goto_7c

    .line 308
    :cond_8d
    shl-int v7, v2, v8

    or-int v2, v6, v7

    move v7, v9

    .line 310
    .end local v6    # "result":I
    .end local v8    # "shift":I
    .end local v9    # "i":I
    .restart local v7    # "i":I
    :cond_92
    move v6, v2

    .line 312
    .local v6, "oneofCount":I
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "i":I
    .local v8, "i":I
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 313
    if-lt v2, v4, :cond_b5

    .line 314
    and-int/lit16 v7, v2, 0x1fff

    .line 315
    .local v7, "result":I
    const/16 v9, 0xd

    .line 316
    .local v9, "shift":I
    :goto_9f
    add-int/lit8 v10, v8, 0x1

    .end local v8    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    move v2, v8

    if-lt v8, v4, :cond_b0

    .line 317
    and-int/lit16 v8, v2, 0x1fff

    shl-int/2addr v8, v9

    or-int/2addr v7, v8

    .line 318
    add-int/lit8 v9, v9, 0xd

    move v8, v10

    goto :goto_9f

    .line 320
    :cond_b0
    shl-int v8, v2, v9

    or-int v2, v7, v8

    move v8, v10

    .line 322
    .end local v7    # "result":I
    .end local v9    # "shift":I
    .end local v10    # "i":I
    .restart local v8    # "i":I
    :cond_b5
    move v7, v2

    .line 324
    .local v7, "hasBitsCount":I
    add-int/lit8 v9, v8, 0x1

    .end local v8    # "i":I
    .local v9, "i":I
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 325
    if-lt v2, v4, :cond_d8

    .line 326
    and-int/lit16 v8, v2, 0x1fff

    .line 327
    .local v8, "result":I
    const/16 v10, 0xd

    .line 328
    .local v10, "shift":I
    :goto_c2
    add-int/lit8 v11, v9, 0x1

    .end local v9    # "i":I
    .local v11, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move v2, v9

    if-lt v9, v4, :cond_d3

    .line 329
    and-int/lit16 v9, v2, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    .line 330
    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_c2

    .line 332
    :cond_d3
    shl-int v9, v2, v10

    or-int v2, v8, v9

    move v9, v11

    .line 334
    .end local v8    # "result":I
    .end local v10    # "shift":I
    .end local v11    # "i":I
    .restart local v9    # "i":I
    :cond_d8
    move v8, v2

    .line 336
    .local v8, "minFieldNumber":I
    add-int/lit8 v10, v9, 0x1

    .end local v9    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 337
    if-lt v2, v4, :cond_fb

    .line 338
    and-int/lit16 v9, v2, 0x1fff

    .line 339
    .local v9, "result":I
    const/16 v11, 0xd

    .line 340
    .local v11, "shift":I
    :goto_e5
    add-int/lit8 v12, v10, 0x1

    .end local v10    # "i":I
    .local v12, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move v2, v10

    if-lt v10, v4, :cond_f6

    .line 341
    and-int/lit16 v10, v2, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    .line 342
    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_e5

    .line 344
    :cond_f6
    shl-int v10, v2, v11

    or-int v2, v9, v10

    move v10, v12

    .line 346
    .end local v9    # "result":I
    .end local v11    # "shift":I
    .end local v12    # "i":I
    .restart local v10    # "i":I
    :cond_fb
    move v9, v2

    .line 348
    .local v9, "maxFieldNumber":I
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "i":I
    .local v11, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 349
    if-lt v2, v4, :cond_11e

    .line 350
    and-int/lit16 v10, v2, 0x1fff

    .line 351
    .local v10, "result":I
    const/16 v12, 0xd

    .line 352
    .local v12, "shift":I
    :goto_108
    add-int/lit8 v13, v11, 0x1

    .end local v11    # "i":I
    .local v13, "i":I
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move v2, v11

    if-lt v11, v4, :cond_119

    .line 353
    and-int/lit16 v11, v2, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    .line 354
    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_108

    .line 356
    :cond_119
    shl-int v11, v2, v12

    or-int v2, v10, v11

    move v11, v13

    .line 358
    .end local v10    # "result":I
    .end local v12    # "shift":I
    .end local v13    # "i":I
    .restart local v11    # "i":I
    :cond_11e
    move v10, v2

    .line 360
    .local v10, "numEntries":I
    add-int/lit8 v12, v11, 0x1

    .end local v11    # "i":I
    .local v12, "i":I
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 361
    if-lt v2, v4, :cond_141

    .line 362
    and-int/lit16 v11, v2, 0x1fff

    .line 363
    .local v11, "result":I
    const/16 v13, 0xd

    .line 364
    .local v13, "shift":I
    :goto_12b
    add-int/lit8 v14, v12, 0x1

    .end local v12    # "i":I
    .local v14, "i":I
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    move v2, v12

    if-lt v12, v4, :cond_13c

    .line 365
    and-int/lit16 v12, v2, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    .line 366
    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_12b

    .line 368
    :cond_13c
    shl-int v12, v2, v13

    or-int v2, v11, v12

    move v12, v14

    .line 370
    .end local v11    # "result":I
    .end local v13    # "shift":I
    .end local v14    # "i":I
    .restart local v12    # "i":I
    :cond_141
    move v11, v2

    .line 372
    .local v11, "mapFieldCount":I
    add-int/lit8 v13, v12, 0x1

    .end local v12    # "i":I
    .local v13, "i":I
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 373
    if-lt v2, v4, :cond_164

    .line 374
    and-int/lit16 v12, v2, 0x1fff

    .line 375
    .local v12, "result":I
    const/16 v14, 0xd

    .line 376
    .local v14, "shift":I
    :goto_14e
    add-int/lit8 v15, v13, 0x1

    .end local v13    # "i":I
    .local v15, "i":I
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    move v2, v13

    if-lt v13, v4, :cond_15f

    .line 377
    and-int/lit16 v13, v2, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    .line 378
    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_14e

    .line 380
    :cond_15f
    shl-int v13, v2, v14

    or-int v2, v12, v13

    move v13, v15

    .line 382
    .end local v12    # "result":I
    .end local v14    # "shift":I
    .end local v15    # "i":I
    .restart local v13    # "i":I
    :cond_164
    move v12, v2

    .line 384
    .local v12, "repeatedFieldCount":I
    add-int/lit8 v14, v13, 0x1

    .end local v13    # "i":I
    .local v14, "i":I
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 385
    if-lt v2, v4, :cond_189

    .line 386
    and-int/lit16 v13, v2, 0x1fff

    .line 387
    .local v13, "result":I
    const/16 v15, 0xd

    .line 388
    .local v15, "shift":I
    :goto_171
    add-int/lit8 v16, v14, 0x1

    .end local v14    # "i":I
    .local v16, "i":I
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    move v2, v14

    if-lt v14, v4, :cond_183

    .line 389
    and-int/lit16 v14, v2, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    .line 390
    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_171

    .line 392
    :cond_183
    shl-int v14, v2, v15

    or-int v2, v13, v14

    move/from16 v14, v16

    .line 394
    .end local v13    # "result":I
    .end local v15    # "shift":I
    .end local v16    # "i":I
    .restart local v14    # "i":I
    :cond_189
    move v13, v2

    .line 395
    .local v13, "checkInitialized":I
    add-int v15, v13, v11

    add-int/2addr v15, v12

    new-array v15, v15, [I

    .line 397
    .local v15, "intArray":[I
    mul-int/lit8 v16, v6, 0x2

    add-int v16, v16, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    move/from16 v17, v13

    move v12, v8

    move v13, v9

    move v8, v7

    move v7, v6

    move v6, v14

    move/from16 v9, v16

    move-object/from16 v16, v15

    .line 400
    .end local v10    # "numEntries":I
    .end local v11    # "mapFieldCount":I
    .end local v14    # "i":I
    .end local v15    # "intArray":[I
    .local v6, "i":I
    .local v7, "oneofCount":I
    .local v8, "hasBitsCount":I
    .local v9, "objectsPosition":I
    .local v12, "minFieldNumber":I
    .local v13, "maxFieldNumber":I
    .local v16, "intArray":[I
    .local v17, "checkInitialized":I
    .local v24, "numEntries":I
    .local v25, "mapFieldCount":I
    .local v26, "repeatedFieldCount":I
    :goto_1a4
    sget-object v10, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 401
    .local v10, "unsafe":Lsun/misc/Unsafe;
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getObjects()[Ljava/lang/Object;

    move-result-object v27

    .line 402
    .local v27, "messageInfoObjects":[Ljava/lang/Object;
    const/4 v11, 0x0

    .line 403
    .local v11, "checkInitializedPosition":I
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    .line 404
    .local v14, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    mul-int/lit8 v15, v24, 0x3

    new-array v15, v15, [I

    .line 405
    .local v15, "buffer":[I
    mul-int/lit8 v4, v24, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 407
    .local v4, "objects":[Ljava/lang/Object;
    move/from16 v19, v17

    .line 408
    .local v19, "mapFieldIndex":I
    add-int v20, v17, v25

    .line 410
    .local v20, "repeatedFieldIndex":I
    const/16 v21, 0x0

    move/from16 v28, v9

    move/from16 v29, v11

    move/from16 v30, v19

    move/from16 v31, v20

    move/from16 v32, v21

    .line 411
    .end local v9    # "objectsPosition":I
    .end local v11    # "checkInitializedPosition":I
    .end local v19    # "mapFieldIndex":I
    .end local v20    # "repeatedFieldIndex":I
    .local v28, "objectsPosition":I
    .local v29, "checkInitializedPosition":I
    .local v30, "mapFieldIndex":I
    .local v31, "repeatedFieldIndex":I
    .local v32, "bufferIndex":I
    :goto_1cb
    if-ge v6, v1, :cond_478

    .line 416
    add-int/lit8 v9, v6, 0x1

    .end local v6    # "i":I
    .local v9, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 417
    const v6, 0xd800

    if-lt v2, v6, :cond_1fc

    .line 418
    and-int/lit16 v6, v2, 0x1fff

    .line 419
    .local v6, "result":I
    const/16 v11, 0xd

    .line 420
    .local v11, "shift":I
    :goto_1dc
    add-int/lit8 v19, v9, 0x1

    .end local v9    # "i":I
    .local v19, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move v2, v9

    move/from16 v33, v1

    const v1, 0xd800

    .end local v1    # "length":I
    .local v33, "length":I
    if-lt v9, v1, :cond_1f5

    .line 421
    and-int/lit16 v1, v2, 0x1fff

    shl-int/2addr v1, v11

    or-int/2addr v6, v1

    .line 422
    add-int/lit8 v11, v11, 0xd

    move/from16 v9, v19

    move/from16 v1, v33

    goto :goto_1dc

    .line 424
    :cond_1f5
    shl-int v1, v2, v11

    or-int v2, v6, v1

    move/from16 v9, v19

    goto :goto_1fe

    .line 417
    .end local v6    # "result":I
    .end local v11    # "shift":I
    .end local v19    # "i":I
    .end local v33    # "length":I
    .restart local v1    # "length":I
    .restart local v9    # "i":I
    :cond_1fc
    move/from16 v33, v1

    .line 426
    .end local v1    # "length":I
    .restart local v33    # "length":I
    :goto_1fe
    move v1, v2

    .line 428
    .local v1, "fieldNumber":I
    add-int/lit8 v6, v9, 0x1

    .end local v9    # "i":I
    .local v6, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 429
    const v9, 0xd800

    if-lt v2, v9, :cond_22e

    .line 430
    and-int/lit16 v9, v2, 0x1fff

    .line 431
    .local v9, "result":I
    const/16 v11, 0xd

    .line 432
    .restart local v11    # "shift":I
    :goto_20e
    add-int/lit8 v19, v6, 0x1

    .end local v6    # "i":I
    .restart local v19    # "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v2, v6

    move/from16 v20, v1

    const v1, 0xd800

    .end local v1    # "fieldNumber":I
    .local v20, "fieldNumber":I
    if-lt v6, v1, :cond_227

    .line 433
    and-int/lit16 v1, v2, 0x1fff

    shl-int/2addr v1, v11

    or-int/2addr v9, v1

    .line 434
    add-int/lit8 v11, v11, 0xd

    move/from16 v6, v19

    move/from16 v1, v20

    goto :goto_20e

    .line 436
    :cond_227
    shl-int v1, v2, v11

    or-int v2, v9, v1

    move/from16 v6, v19

    goto :goto_230

    .line 429
    .end local v9    # "result":I
    .end local v11    # "shift":I
    .end local v19    # "i":I
    .end local v20    # "fieldNumber":I
    .restart local v1    # "fieldNumber":I
    .restart local v6    # "i":I
    :cond_22e
    move/from16 v20, v1

    .line 438
    .end local v1    # "fieldNumber":I
    .restart local v20    # "fieldNumber":I
    :goto_230
    move v1, v2

    .line 439
    .local v1, "fieldTypeWithExtraBits":I
    and-int/lit16 v9, v1, 0xff

    .line 441
    .local v9, "fieldType":I
    and-int/lit16 v11, v1, 0x400

    if-eqz v11, :cond_23d

    .line 442
    add-int/lit8 v11, v29, 0x1

    .end local v29    # "checkInitializedPosition":I
    .local v11, "checkInitializedPosition":I
    aput v32, v16, v29

    move/from16 v29, v11

    .line 450
    .end local v11    # "checkInitializedPosition":I
    .restart local v29    # "checkInitializedPosition":I
    :cond_23d
    const/16 v23, 0x0

    const/16 v34, 0x1

    const/16 v11, 0x33

    if-lt v9, v11, :cond_30a

    .line 451
    add-int/lit8 v11, v6, 0x1

    .end local v6    # "i":I
    .local v11, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 452
    const v6, 0xd800

    if-lt v2, v6, :cond_275

    .line 453
    and-int/lit16 v6, v2, 0x1fff

    .line 454
    .local v6, "result":I
    const/16 v22, 0xd

    .line 455
    .local v22, "shift":I
    :goto_254
    add-int/lit8 v36, v11, 0x1

    .end local v11    # "i":I
    .local v36, "i":I
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move v2, v11

    move/from16 v37, v3

    const v3, 0xd800

    .end local v3    # "fieldCount":I
    .local v37, "fieldCount":I
    if-lt v11, v3, :cond_26e

    .line 456
    and-int/lit16 v3, v2, 0x1fff

    shl-int v3, v3, v22

    or-int/2addr v6, v3

    .line 457
    add-int/lit8 v22, v22, 0xd

    move/from16 v11, v36

    move/from16 v3, v37

    goto :goto_254

    .line 459
    :cond_26e
    shl-int v3, v2, v22

    or-int v2, v6, v3

    move/from16 v11, v36

    goto :goto_277

    .line 452
    .end local v6    # "result":I
    .end local v22    # "shift":I
    .end local v36    # "i":I
    .end local v37    # "fieldCount":I
    .restart local v3    # "fieldCount":I
    .restart local v11    # "i":I
    :cond_275
    move/from16 v37, v3

    .line 461
    .end local v3    # "fieldCount":I
    .restart local v37    # "fieldCount":I
    :goto_277
    move v3, v2

    .line 463
    .local v3, "oneofIndex":I
    add-int/lit8 v6, v9, -0x33

    .line 464
    .local v6, "oneofFieldType":I
    move/from16 v22, v2

    const/16 v2, 0x9

    .end local v2    # "next":I
    .local v22, "next":I
    if-eq v6, v2, :cond_2af

    const/16 v2, 0x11

    if-ne v6, v2, :cond_287

    move/from16 v19, v3

    goto :goto_2b1

    .line 467
    :cond_287
    const/16 v2, 0xc

    if-ne v6, v2, :cond_2ac

    .line 470
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getSyntax()Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    move-result-object v2

    move/from16 v19, v3

    .end local v3    # "oneofIndex":I
    .local v19, "oneofIndex":I
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;->PROTO2:Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29d

    and-int/lit16 v2, v1, 0x800

    if-eqz v2, :cond_2bf

    .line 472
    :cond_29d
    div-int/lit8 v2, v32, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v21, v27, v28

    aput-object v21, v4, v2

    move/from16 v28, v3

    goto :goto_2bf

    .line 467
    .end local v19    # "oneofIndex":I
    .local v3, "oneofIndex":I
    .restart local v28    # "objectsPosition":I
    :cond_2ac
    move/from16 v19, v3

    .end local v3    # "oneofIndex":I
    .restart local v19    # "oneofIndex":I
    goto :goto_2bf

    .line 464
    .end local v19    # "oneofIndex":I
    .restart local v3    # "oneofIndex":I
    :cond_2af
    move/from16 v19, v3

    .line 466
    .end local v3    # "oneofIndex":I
    .restart local v19    # "oneofIndex":I
    :goto_2b1
    div-int/lit8 v2, v32, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v21, v27, v28

    aput-object v21, v4, v2

    move/from16 v28, v3

    .line 477
    .end local v3    # "objectsPosition":I
    .restart local v28    # "objectsPosition":I
    :cond_2bf
    :goto_2bf
    mul-int/lit8 v3, v19, 0x2

    .line 478
    .local v3, "index":I
    aget-object v2, v27, v3

    .line 479
    .local v2, "o":Ljava/lang/Object;
    move/from16 v21, v3

    .end local v3    # "index":I
    .local v21, "index":I
    instance-of v3, v2, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_2cd

    .line 480
    move-object v3, v2

    check-cast v3, Ljava/lang/reflect/Field;

    .local v3, "oneofField":Ljava/lang/reflect/Field;
    goto :goto_2d6

    .line 482
    .end local v3    # "oneofField":Ljava/lang/reflect/Field;
    :cond_2cd
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-static {v14, v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 487
    .restart local v3    # "oneofField":Ljava/lang/reflect/Field;
    aput-object v3, v27, v21

    .line 490
    :goto_2d6
    move-object/from16 v38, v4

    move/from16 v36, v5

    .end local v4    # "objects":[Ljava/lang/Object;
    .end local v5    # "unusedFlags":I
    .local v36, "unusedFlags":I
    .local v38, "objects":[Ljava/lang/Object;
    invoke-virtual {v10, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 493
    .local v4, "fieldOffset":I
    add-int/lit8 v5, v21, 0x1

    .line 494
    .end local v21    # "index":I
    .local v5, "index":I
    aget-object v2, v27, v5

    .line 495
    move-object/from16 v21, v3

    .end local v3    # "oneofField":Ljava/lang/reflect/Field;
    .local v21, "oneofField":Ljava/lang/reflect/Field;
    instance-of v3, v2, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_2ed

    .line 496
    move-object v3, v2

    check-cast v3, Ljava/lang/reflect/Field;

    .local v3, "oneofCaseField":Ljava/lang/reflect/Field;
    goto :goto_2f6

    .line 498
    .end local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    :cond_2ed
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-static {v14, v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 499
    .restart local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    aput-object v3, v27, v5

    .line 502
    :goto_2f6
    move/from16 v34, v4

    move/from16 v35, v5

    .end local v4    # "fieldOffset":I
    .end local v5    # "index":I
    .local v34, "fieldOffset":I
    .local v35, "index":I
    invoke-virtual {v10, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 503
    .local v4, "presenceFieldOffset":I
    const/4 v2, 0x0

    .line 504
    .end local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    .end local v6    # "oneofFieldType":I
    .end local v19    # "oneofIndex":I
    .end local v21    # "oneofField":Ljava/lang/reflect/Field;
    .end local v35    # "index":I
    .local v2, "presenceMaskShift":I
    move-object/from16 v35, v0

    move v0, v4

    move v6, v11

    move/from16 v5, v22

    move/from16 v4, v34

    goto/16 :goto_432

    .line 505
    .end local v11    # "i":I
    .end local v22    # "next":I
    .end local v34    # "fieldOffset":I
    .end local v36    # "unusedFlags":I
    .end local v37    # "fieldCount":I
    .end local v38    # "objects":[Ljava/lang/Object;
    .local v2, "next":I
    .local v3, "fieldCount":I
    .local v4, "objects":[Ljava/lang/Object;
    .local v5, "unusedFlags":I
    .local v6, "i":I
    :cond_30a
    move/from16 v37, v3

    move-object/from16 v38, v4

    move/from16 v36, v5

    .end local v3    # "fieldCount":I
    .end local v4    # "objects":[Ljava/lang/Object;
    .end local v5    # "unusedFlags":I
    .restart local v36    # "unusedFlags":I
    .restart local v37    # "fieldCount":I
    .restart local v38    # "objects":[Ljava/lang/Object;
    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v4, v27, v28

    check-cast v4, Ljava/lang/String;

    invoke-static {v14, v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 506
    .local v4, "field":Ljava/lang/reflect/Field;
    const/16 v5, 0x31

    const/16 v11, 0x9

    if-eq v9, v11, :cond_38e

    const/16 v11, 0x11

    if-ne v9, v11, :cond_326

    goto/16 :goto_38e

    .line 508
    :cond_326
    const/16 v11, 0x1b

    if-eq v9, v11, :cond_380

    if-ne v9, v5, :cond_32d

    goto :goto_380

    .line 511
    :cond_32d
    const/16 v11, 0xc

    if-eq v9, v11, :cond_366

    const/16 v11, 0x1e

    if-eq v9, v11, :cond_366

    const/16 v11, 0x2c

    if-ne v9, v11, :cond_33a

    goto :goto_366

    .line 520
    :cond_33a
    const/16 v11, 0x32

    if-ne v9, v11, :cond_39a

    .line 521
    add-int/lit8 v11, v30, 0x1

    .end local v30    # "mapFieldIndex":I
    .local v11, "mapFieldIndex":I
    aput v32, v16, v30

    .line 522
    div-int/lit8 v19, v32, 0x3

    mul-int/lit8 v19, v19, 0x2

    add-int/lit8 v21, v3, 0x1

    .end local v3    # "objectsPosition":I
    .local v21, "objectsPosition":I
    aget-object v3, v27, v3

    aput-object v3, v38, v19

    .line 523
    and-int/lit16 v3, v1, 0x800

    if-eqz v3, :cond_361

    .line 524
    div-int/lit8 v3, v32, 0x3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v19, v21, 0x1

    .end local v21    # "objectsPosition":I
    .local v19, "objectsPosition":I
    aget-object v21, v27, v21

    aput-object v21, v38, v3

    move/from16 v30, v11

    move/from16 v3, v19

    goto :goto_39a

    .line 523
    .end local v19    # "objectsPosition":I
    .restart local v21    # "objectsPosition":I
    :cond_361
    move/from16 v30, v11

    move/from16 v3, v21

    goto :goto_39a

    .line 516
    .end local v11    # "mapFieldIndex":I
    .end local v21    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    .restart local v30    # "mapFieldIndex":I
    :cond_366
    :goto_366
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getSyntax()Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    move-result-object v11

    sget-object v5, Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;->PROTO2:Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    if-eq v11, v5, :cond_372

    and-int/lit16 v5, v1, 0x800

    if-eqz v5, :cond_39a

    .line 518
    :cond_372
    div-int/lit8 v5, v32, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v11, v3, 0x1

    .end local v3    # "objectsPosition":I
    .local v11, "objectsPosition":I
    aget-object v3, v27, v3

    aput-object v3, v38, v5

    move v3, v11

    goto :goto_39a

    .line 510
    .end local v11    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    :cond_380
    :goto_380
    div-int/lit8 v5, v32, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v11, v3, 0x1

    .end local v3    # "objectsPosition":I
    .restart local v11    # "objectsPosition":I
    aget-object v3, v27, v3

    aput-object v3, v38, v5

    move v3, v11

    goto :goto_39a

    .line 507
    .end local v11    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    :cond_38e
    :goto_38e
    div-int/lit8 v5, v32, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v11

    aput-object v11, v38, v5

    .line 528
    :cond_39a
    :goto_39a
    move v5, v2

    move v11, v3

    .end local v2    # "next":I
    .end local v3    # "objectsPosition":I
    .local v5, "next":I
    .restart local v11    # "objectsPosition":I
    invoke-virtual {v10, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 529
    .local v2, "fieldOffset":I
    and-int/lit16 v3, v1, 0x1000

    if-eqz v3, :cond_3a6

    goto :goto_3a8

    :cond_3a6
    move/from16 v34, v23

    .line 530
    .local v34, "hasHasBit":Z
    :goto_3a8
    if-eqz v34, :cond_40e

    const/16 v3, 0x11

    if-gt v9, v3, :cond_40e

    .line 531
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "i":I
    .local v3, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 532
    const v6, 0xd800

    if-lt v5, v6, :cond_3dd

    .line 533
    and-int/lit16 v6, v5, 0x1fff

    .line 534
    .local v6, "result":I
    const/16 v21, 0xd

    .line 535
    .local v21, "shift":I
    :goto_3bd
    add-int/lit8 v22, v3, 0x1

    .end local v3    # "i":I
    .local v22, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move v5, v3

    move-object/from16 v35, v0

    const v0, 0xd800

    .end local v0    # "info":Ljava/lang/String;
    .local v35, "info":Ljava/lang/String;
    if-lt v3, v0, :cond_3d7

    .line 536
    and-int/lit16 v3, v5, 0x1fff

    shl-int v3, v3, v21

    or-int/2addr v6, v3

    .line 537
    add-int/lit8 v21, v21, 0xd

    move/from16 v3, v22

    move-object/from16 v0, v35

    goto :goto_3bd

    .line 539
    :cond_3d7
    shl-int v3, v5, v21

    or-int/2addr v3, v6

    move/from16 v6, v22

    .end local v5    # "next":I
    .local v3, "next":I
    goto :goto_3e2

    .line 532
    .end local v6    # "result":I
    .end local v21    # "shift":I
    .end local v22    # "i":I
    .end local v35    # "info":Ljava/lang/String;
    .restart local v0    # "info":Ljava/lang/String;
    .local v3, "i":I
    .restart local v5    # "next":I
    :cond_3dd
    move-object/from16 v35, v0

    move v0, v6

    .end local v0    # "info":Ljava/lang/String;
    .restart local v35    # "info":Ljava/lang/String;
    move v6, v3

    move v3, v5

    .line 541
    .end local v5    # "next":I
    .local v3, "next":I
    .local v6, "i":I
    :goto_3e2
    move v5, v3

    .line 544
    .local v5, "hasBitsIndex":I
    mul-int/lit8 v18, v7, 0x2

    div-int/lit8 v21, v5, 0x20

    add-int v18, v18, v21

    .line 545
    .local v18, "index":I
    aget-object v0, v27, v18

    .line 546
    .local v0, "o":Ljava/lang/Object;
    move/from16 v22, v2

    .end local v2    # "fieldOffset":I
    .local v22, "fieldOffset":I
    instance-of v2, v0, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_3f5

    .line 547
    move-object v2, v0

    check-cast v2, Ljava/lang/reflect/Field;

    .local v2, "hasBitsField":Ljava/lang/reflect/Field;
    goto :goto_3fe

    .line 549
    .end local v2    # "hasBitsField":Ljava/lang/reflect/Field;
    :cond_3f5
    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    invoke-static {v14, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 550
    .restart local v2    # "hasBitsField":Ljava/lang/reflect/Field;
    aput-object v2, v27, v18

    .line 553
    :goto_3fe
    move/from16 v39, v3

    move-object/from16 v28, v4

    .end local v3    # "next":I
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .local v28, "field":Ljava/lang/reflect/Field;
    .local v39, "next":I
    invoke-virtual {v10, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    .line 554
    .local v3, "presenceFieldOffset":I
    rem-int/lit8 v5, v5, 0x20

    .line 555
    .end local v0    # "o":Ljava/lang/Object;
    .end local v2    # "hasBitsField":Ljava/lang/reflect/Field;
    .end local v18    # "index":I
    .local v5, "presenceMaskShift":I
    move v4, v3

    move v2, v5

    move/from16 v5, v39

    goto :goto_419

    .line 530
    .end local v3    # "presenceFieldOffset":I
    .end local v22    # "fieldOffset":I
    .end local v28    # "field":Ljava/lang/reflect/Field;
    .end local v35    # "info":Ljava/lang/String;
    .end local v39    # "next":I
    .local v0, "info":Ljava/lang/String;
    .local v2, "fieldOffset":I
    .restart local v4    # "field":Ljava/lang/reflect/Field;
    .local v5, "next":I
    :cond_40e
    move-object/from16 v35, v0

    move/from16 v22, v2

    move-object/from16 v28, v4

    .line 556
    .end local v0    # "info":Ljava/lang/String;
    .end local v2    # "fieldOffset":I
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .restart local v22    # "fieldOffset":I
    .restart local v28    # "field":Ljava/lang/reflect/Field;
    .restart local v35    # "info":Ljava/lang/String;
    const v0, 0xfffff

    .line 557
    .local v0, "presenceFieldOffset":I
    const/4 v2, 0x0

    move v4, v0

    .line 560
    .end local v0    # "presenceFieldOffset":I
    .local v2, "presenceMaskShift":I
    .local v4, "presenceFieldOffset":I
    :goto_419
    const/16 v0, 0x12

    if-lt v9, v0, :cond_42d

    const/16 v0, 0x31

    if-gt v9, v0, :cond_42d

    .line 563
    add-int/lit8 v0, v31, 0x1

    .end local v31    # "repeatedFieldIndex":I
    .local v0, "repeatedFieldIndex":I
    aput v22, v16, v31

    move/from16 v31, v0

    move v0, v4

    move/from16 v28, v11

    move/from16 v4, v22

    goto :goto_432

    .line 567
    .end local v0    # "repeatedFieldIndex":I
    .end local v28    # "field":Ljava/lang/reflect/Field;
    .end local v34    # "hasHasBit":Z
    .restart local v31    # "repeatedFieldIndex":I
    :cond_42d
    move v0, v4

    move/from16 v28, v11

    move/from16 v4, v22

    .end local v11    # "objectsPosition":I
    .end local v22    # "fieldOffset":I
    .local v0, "presenceFieldOffset":I
    .local v4, "fieldOffset":I
    .local v28, "objectsPosition":I
    :goto_432
    add-int/lit8 v3, v32, 0x1

    .end local v32    # "bufferIndex":I
    .local v3, "bufferIndex":I
    aput v20, v15, v32

    .line 568
    add-int/lit8 v11, v3, 0x1

    .line 569
    .end local v3    # "bufferIndex":I
    .local v11, "bufferIndex":I
    move/from16 v18, v0

    .end local v0    # "presenceFieldOffset":I
    .local v18, "presenceFieldOffset":I
    and-int/lit16 v0, v1, 0x200

    if-eqz v0, :cond_441

    const/high16 v0, 0x20000000

    goto :goto_443

    :cond_441
    move/from16 v0, v23

    .line 570
    :goto_443
    move/from16 v19, v0

    and-int/lit16 v0, v1, 0x100

    if-eqz v0, :cond_44c

    const/high16 v0, 0x10000000

    goto :goto_44e

    :cond_44c
    move/from16 v0, v23

    :goto_44e
    or-int v0, v19, v0

    .line 571
    move/from16 v19, v0

    and-int/lit16 v0, v1, 0x800

    if-eqz v0, :cond_459

    .line 572
    const/high16 v23, -0x80000000

    goto :goto_45a

    .line 573
    :cond_459
    nop

    :goto_45a
    or-int v0, v19, v23

    shl-int/lit8 v19, v9, 0x14

    or-int v0, v0, v19

    or-int/2addr v0, v4

    aput v0, v15, v3

    .line 576
    add-int/lit8 v32, v11, 0x1

    .end local v11    # "bufferIndex":I
    .restart local v32    # "bufferIndex":I
    shl-int/lit8 v0, v2, 0x14

    or-int v0, v0, v18

    aput v0, v15, v11

    .line 577
    .end local v1    # "fieldTypeWithExtraBits":I
    .end local v2    # "presenceMaskShift":I
    .end local v4    # "fieldOffset":I
    .end local v9    # "fieldType":I
    .end local v18    # "presenceFieldOffset":I
    .end local v20    # "fieldNumber":I
    move v2, v5

    move/from16 v1, v33

    move-object/from16 v0, v35

    move/from16 v5, v36

    move/from16 v3, v37

    move-object/from16 v4, v38

    goto/16 :goto_1cb

    .line 579
    .end local v33    # "length":I
    .end local v35    # "info":Ljava/lang/String;
    .end local v36    # "unusedFlags":I
    .end local v37    # "fieldCount":I
    .end local v38    # "objects":[Ljava/lang/Object;
    .local v0, "info":Ljava/lang/String;
    .local v1, "length":I
    .local v2, "next":I
    .local v3, "fieldCount":I
    .local v4, "objects":[Ljava/lang/Object;
    .local v5, "unusedFlags":I
    :cond_478
    move-object/from16 v35, v0

    move/from16 v33, v1

    move-object/from16 v38, v4

    .end local v0    # "info":Ljava/lang/String;
    .end local v1    # "length":I
    .end local v4    # "objects":[Ljava/lang/Object;
    .restart local v33    # "length":I
    .restart local v35    # "info":Ljava/lang/String;
    .restart local v38    # "objects":[Ljava/lang/Object;
    new-instance v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    .line 584
    move-object v0, v14

    .end local v14    # "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local v0, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual/range {p0 .. p0}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v14

    move-object v1, v10

    move-object v10, v15

    .end local v15    # "buffer":[I
    .local v1, "unsafe":Lsun/misc/Unsafe;
    .local v10, "buffer":[I
    const/4 v15, 0x0

    add-int v18, v17, v25

    move-object/from16 v19, p1

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move-object/from16 v11, v38

    .end local v38    # "objects":[Ljava/lang/Object;
    .local v11, "objects":[Ljava/lang/Object;
    invoke-direct/range {v9 .. v23}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILandroid/net/http/internal/com/google/protobuf/MessageLite;Z[IIILandroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)V

    .line 579
    return-object v9
.end method

.method private blacklist numberAt(I)I
    .registers 3
    .param p1, "pos"    # I

    .line 4652
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    aget v0, v0, p1

    return v0
.end method

.method private static blacklist offset(I)J
    .registers 3
    .param p0, "value"    # I

    .line 4680
    const v0, 0xfffff

    and-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0
.end method

.method private static blacklist oneofBooleanAt(Ljava/lang/Object;J)Z
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)Z"
        }
    .end annotation

    .line 4742
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static blacklist oneofDoubleAt(Ljava/lang/Object;J)D
    .registers 5
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)D"
        }
    .end annotation

    .line 4726
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method private static blacklist oneofFloatAt(Ljava/lang/Object;J)F
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)F"
        }
    .end annotation

    .line 4730
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method private static blacklist oneofIntAt(Ljava/lang/Object;J)I
    .registers 4
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    .line 4734
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private static blacklist oneofLongAt(Ljava/lang/Object;J)J
    .registers 5
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    .line 4738
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist parseMapField(Ljava/lang/Object;[BIIIJLandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 22
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "bufferPosition"    # I
    .param p6, "fieldOffset"    # J
    .param p8, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(TT;[BIIIJ",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3737
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-wide/from16 v7, p6

    sget-object v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3738
    .local v9, "unsafe":Lsun/misc/Unsafe;
    move/from16 v10, p5

    invoke-direct {p0, v10}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v11

    .line 3739
    .local v11, "mapDefaultEntry":Ljava/lang/Object;
    invoke-virtual {v9, p1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 3740
    .local v1, "mapField":Ljava/lang/Object;
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v2, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 3741
    move-object v2, v1

    .line 3742
    .local v2, "oldMapField":Ljava/lang/Object;
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v11}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 3743
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3744
    invoke-virtual {v9, p1, v7, v8, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v12, v1

    goto :goto_28

    .line 3740
    .end local v2    # "oldMapField":Ljava/lang/Object;
    :cond_27
    move-object v12, v1

    .line 3746
    .end local v1    # "mapField":Ljava/lang/Object;
    .local v12, "mapField":Ljava/lang/Object;
    :goto_28
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 3750
    invoke-interface {v1, v11}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v4

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 3751
    invoke-interface {v1, v12}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    .line 3746
    move-object v0, p0

    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->decodeMapEntry([BIILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    return v4
.end method

.method private blacklist parseOneofField(Ljava/lang/Object;[BIIIIIIIJILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 34
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "tag"    # I
    .param p6, "number"    # I
    .param p7, "wireType"    # I
    .param p8, "typeAndOffset"    # I
    .param p9, "fieldType"    # I
    .param p10, "fieldOffset"    # J
    .param p12, "bufferPosition"    # I
    .param p13, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIIJI",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3769
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move-wide/from16 v12, p10

    move/from16 v14, p12

    sget-object v15, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3770
    .local v15, "unsafe":Lsun/misc/Unsafe;
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v3, v14, 0x2

    aget v2, v2, v3

    const v3, 0xfffff

    and-int/2addr v2, v3

    int-to-long v2, v2

    .line 3771
    .local v2, "oneofCaseOffset":J
    const/4 v4, 0x5

    const/4 v6, 0x2

    packed-switch p9, :pswitch_data_24a

    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .local v8, "oneofCaseOffset":J
    goto/16 :goto_248

    .line 3888
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_29
    const/4 v4, 0x3

    if-ne v11, v4, :cond_53

    .line 3889
    move-wide v3, v2

    .end local v2    # "oneofCaseOffset":J
    .local v3, "oneofCaseOffset":J
    invoke-direct {v0, v1, v10, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3890
    .local v2, "current":Ljava/lang/Object;
    and-int/lit8 v5, v9, -0x8

    or-int/lit8 v7, v5, 0x4

    .line 3891
    .local v7, "endTag":I
    nop

    .line 3894
    move-wide v4, v3

    .end local v3    # "oneofCaseOffset":J
    .local v4, "oneofCaseOffset":J
    invoke-direct {v0, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3892
    move/from16 v6, p4

    move-object/from16 v8, p13

    move-wide/from16 v16, v4

    move-object/from16 v4, p2

    move/from16 v5, p3

    .end local v4    # "oneofCaseOffset":J
    .local v16, "oneofCaseOffset":J
    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3900
    move v5, v7

    move-object v7, v8

    .end local v7    # "endTag":I
    .end local p3    # "position":I
    .local v3, "position":I
    .local v5, "endTag":I
    invoke-direct {v0, v1, v10, v14, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3901
    .end local v2    # "current":Ljava/lang/Object;
    .end local v5    # "endTag":I
    move-object v2, v4

    move-wide/from16 v8, v16

    goto/16 :goto_248

    .line 3888
    .end local v3    # "position":I
    .end local v16    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_53
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    move-object v2, v4

    move v3, v5

    move-wide/from16 v8, v16

    goto/16 :goto_248

    .line 3881
    .end local v16    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_61
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    if-nez v11, :cond_86

    .line 3882
    invoke-static {v4, v5, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3883
    .end local p3    # "position":I
    .local v2, "position":I
    iget-wide v5, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v5, v6}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v15, v1, v12, v13, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3884
    move-wide/from16 v5, v16

    .end local v16    # "oneofCaseOffset":J
    .local v5, "oneofCaseOffset":J
    invoke-virtual {v15, v1, v5, v6, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v3, v2

    move-object v2, v4

    move-wide v8, v5

    goto/16 :goto_248

    .line 3881
    .end local v2    # "position":I
    .end local v5    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_86
    move-wide/from16 v2, v16

    .end local v16    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3874
    :pswitch_8d
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-nez v11, :cond_ae

    .line 3875
    invoke-static {v4, v5, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3876
    .end local p3    # "position":I
    .local v5, "position":I
    iget v6, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v6}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v15, v1, v12, v13, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3877
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3874
    .end local v5    # "position":I
    .restart local p3    # "position":I
    :cond_ae
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3860
    :pswitch_b3
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-nez v11, :cond_f9

    .line 3861
    invoke-static {v4, v5, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3862
    .end local p3    # "position":I
    .restart local v5    # "position":I
    iget v6, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3863
    .local v6, "enumValue":I
    invoke-direct {v0, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v8

    .line 3864
    .local v8, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    if-eqz v8, :cond_e3

    invoke-interface {v8, v6}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v16

    if-eqz v16, :cond_d2

    move/from16 p3, v5

    move-object/from16 v16, v8

    goto :goto_e7

    .line 3869
    :cond_d2
    move/from16 p3, v5

    .end local v5    # "position":I
    .restart local p3    # "position":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v5

    move-object/from16 v16, v8

    .end local v8    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .local v16, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    int-to-long v7, v6

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v5, v9, v7}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    goto :goto_f1

    .line 3864
    .end local v16    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .end local p3    # "position":I
    .restart local v5    # "position":I
    .restart local v8    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    :cond_e3
    move/from16 p3, v5

    move-object/from16 v16, v8

    .line 3865
    .end local v5    # "position":I
    .end local v8    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .restart local v16    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .restart local p3    # "position":I
    :goto_e7
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3866
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3871
    .end local v6    # "enumValue":I
    .end local v16    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    :goto_f1
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move/from16 v3, p3

    goto/16 :goto_248

    .line 3860
    :cond_f9
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3853
    :pswitch_100
    move-object/from16 v4, p2

    move/from16 v5, p3

    if-ne v11, v6, :cond_119

    .line 3854
    move-object/from16 v7, p13

    invoke-static {v4, v5, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBytes([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3855
    .end local p3    # "position":I
    .restart local v5    # "position":I
    iget-object v6, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v15, v1, v12, v13, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3856
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3853
    .end local v5    # "position":I
    .restart local p3    # "position":I
    :cond_119
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_248

    .line 3844
    :pswitch_120
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-ne v11, v6, :cond_145

    .line 3845
    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .local v16, "oneofCaseOffset":J
    invoke-direct {v0, v1, v10, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3846
    .local v2, "current":Ljava/lang/Object;
    nop

    .line 3848
    invoke-direct {v0, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 3847
    move/from16 v6, p4

    move-wide/from16 v8, v16

    .end local v16    # "oneofCaseOffset":J
    .local v8, "oneofCaseOffset":J
    invoke-static/range {v2 .. v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3849
    move-object/from16 v19, v4

    move-object v4, v2

    move-object/from16 v2, v19

    .end local v2    # "current":Ljava/lang/Object;
    .end local p3    # "position":I
    .restart local v3    # "position":I
    .local v4, "current":Ljava/lang/Object;
    invoke-direct {v0, v1, v10, v14, v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3850
    .end local v4    # "current":Ljava/lang/Object;
    goto/16 :goto_248

    .line 3844
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_145
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    goto/16 :goto_248

    .line 3826
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_14a
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v6, :cond_248

    .line 3827
    invoke-static {v2, v3, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3828
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget v4, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3829
    .local v4, "length":I
    if-nez v4, :cond_161

    .line 3830
    const-string v5, ""

    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_180

    .line 3832
    :cond_161
    const/high16 v5, 0x20000000

    and-int v5, p8, v5

    if-eqz v5, :cond_175

    add-int v5, v3, v4

    .line 3833
    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v5

    if-eqz v5, :cond_170

    goto :goto_175

    .line 3834
    :cond_170
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v5

    throw v5

    .line 3836
    :cond_175
    :goto_175
    new-instance v5, Ljava/lang/String;

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v2, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 3837
    .local v5, "value":Ljava/lang/String;
    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3838
    add-int/2addr v3, v4

    .line 3840
    .end local v5    # "value":Ljava/lang/String;
    :goto_180
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3841
    .end local v4    # "length":I
    goto/16 :goto_248

    .line 3819
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_185
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_248

    .line 3820
    invoke-static {v2, v3, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3821
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget-wide v5, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v17, 0x0

    cmp-long v4, v5, v17

    if-eqz v4, :cond_19c

    const/4 v5, 0x1

    goto :goto_19d

    :cond_19c
    const/4 v5, 0x0

    :goto_19d
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3822
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_248

    .line 3812
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_1a9
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v4, :cond_248

    .line 3813
    invoke-static/range {p2 .. p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3814
    add-int/lit8 v3, v3, 0x4

    .line 3815
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_248

    .line 3804
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_1c4
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    const/4 v4, 0x1

    if-ne v11, v4, :cond_248

    .line 3805
    invoke-static/range {p2 .. p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3806
    add-int/lit8 v3, v3, 0x8

    .line 3807
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_248

    .line 3796
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_1e0
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_248

    .line 3797
    invoke-static {v2, v3, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3798
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget v4, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3799
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_248

    .line 3788
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_1fa
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_248

    .line 3789
    invoke-static {v2, v3, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3790
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget-wide v4, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3791
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_248

    .line 3780
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_214
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v4, :cond_248

    .line 3781
    invoke-static/range {p2 .. p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3782
    add-int/lit8 v3, v3, 0x4

    .line 3783
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_248

    .line 3773
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_22e
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    const/4 v4, 0x1

    if-ne v11, v4, :cond_248

    .line 3774
    invoke-static/range {p2 .. p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3775
    add-int/lit8 v3, v3, 0x8

    .line 3776
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3906
    :cond_248
    :goto_248
    return v3

    nop

    :pswitch_data_24a
    .packed-switch 0x33
        :pswitch_22e
        :pswitch_214
        :pswitch_1fa
        :pswitch_1fa
        :pswitch_1e0
        :pswitch_1c4
        :pswitch_1a9
        :pswitch_185
        :pswitch_14a
        :pswitch_120
        :pswitch_100
        :pswitch_1e0
        :pswitch_b3
        :pswitch_1a9
        :pswitch_1c4
        :pswitch_8d
        :pswitch_61
        :pswitch_29
    .end packed-switch
.end method

.method private blacklist parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 28
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "tag"    # I
    .param p6, "number"    # I
    .param p7, "wireType"    # I
    .param p8, "bufferPosition"    # I
    .param p9, "typeAndOffset"    # J
    .param p11, "fieldType"    # I
    .param p12, "fieldOffset"    # J
    .param p14, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIJIJ",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3578
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move/from16 v8, p7

    move/from16 v9, p8

    move-wide/from16 v10, p12

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 3579
    .local v1, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v2

    if-nez v2, :cond_25

    .line 3580
    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->size()I

    move-result v2

    .line 3581
    .local v2, "size":I
    mul-int/lit8 v3, v2, 0x2

    invoke-interface {v1, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 3582
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, v10, v11, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v4, v1

    goto :goto_26

    .line 3579
    .end local v2    # "size":I
    :cond_25
    move-object v4, v1

    .line 3584
    .end local v1    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    :goto_26
    const/4 v1, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x2

    packed-switch p11, :pswitch_data_1ec

    goto/16 :goto_1e9

    .line 3710
    :pswitch_2e
    const/4 v1, 0x3

    if-ne v8, v1, :cond_4a

    .line 3711
    nop

    .line 3713
    invoke-direct {p0, v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 3712
    move-object v3, p2

    move/from16 v5, p4

    move/from16 v2, p5

    move-object/from16 v7, p14

    move-object v6, v4

    move/from16 v4, p3

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeGroupList(Landroid/net/http/internal/com/google/protobuf/Schema;I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move-object v2, v3

    move-object v5, v7

    move v2, v1

    move-object v4, v6

    .end local v6    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v1, "position":I
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_1eb

    .line 3710
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_4a
    move-object v2, p2

    move/from16 v1, p3

    move-object/from16 v5, p14

    goto/16 :goto_1e9

    .line 3703
    :pswitch_51
    move-object v2, p2

    move/from16 v1, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_5f

    .line 3704
    invoke-static {p2, v1, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedSInt64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto/16 :goto_1eb

    .line 3705
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_5f
    if-nez v8, :cond_72

    .line 3706
    move v3, v1

    move-object v6, v5

    move/from16 v1, p5

    move-object v5, v4

    move/from16 v4, p4

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v5, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeSInt64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v1, v2

    move-object v4, v5

    move-object v5, v6

    move v2, v3

    .end local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v3, "position":I
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_1eb

    .line 3705
    .end local v3    # "position":I
    .restart local p3    # "position":I
    :cond_72
    move-object v12, v2

    move v2, v1

    move-object v1, v12

    goto/16 :goto_1e9

    .line 3695
    :pswitch_77
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_84

    .line 3696
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedSInt32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .local v2, "position":I
    goto/16 :goto_1eb

    .line 3697
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_84
    if-nez v8, :cond_1e9

    .line 3698
    move v3, v2

    move-object v6, v5

    move-object v2, v1

    move-object v5, v4

    move/from16 v4, p4

    move/from16 v1, p5

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeSInt32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v1, v2

    move-object v4, v5

    move-object v5, v6

    move v2, v3

    .end local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .restart local v3    # "position":I
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_1eb

    .line 3678
    .end local v3    # "position":I
    .restart local p3    # "position":I
    :pswitch_98
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_a5

    .line 3679
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v6, v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_b5

    .line 3680
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_a5
    if-nez v8, :cond_1e9

    .line 3681
    move v3, v2

    move-object v6, v5

    move-object v2, v1

    move-object v5, v4

    move/from16 v4, p4

    move/from16 v1, p5

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v4, v5

    move v6, v3

    .line 3685
    .end local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "position":I
    :goto_b5
    nop

    .line 3689
    invoke-direct {p0, v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    .line 3685
    move-object v2, v4

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    const/4 v4, 0x0

    move-object v0, p1

    move/from16 v1, p6

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 3692
    move-object v4, v2

    .end local v2    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move v2, v6

    goto/16 :goto_1eb

    .line 3672
    .end local v6    # "position":I
    .restart local p3    # "position":I
    :pswitch_c8
    if-ne v8, v3, :cond_1e9

    .line 3673
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBytesList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .local v2, "position":I
    goto/16 :goto_1eb

    .line 3659
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :pswitch_d9
    if-ne v8, v3, :cond_1e9

    .line 3660
    nop

    .line 3662
    invoke-direct {p0, v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 3661
    move-object v2, p2

    move/from16 v3, p3

    move/from16 v1, p5

    move-object/from16 v6, p14

    move-object v5, v4

    move/from16 v4, p4

    .end local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageList(Landroid/net/http/internal/com/google/protobuf/Schema;I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    move-object v4, v5

    .end local v5    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v0, "position":I
    .restart local v4    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_1eb

    .line 3650
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :pswitch_f2
    if-ne v8, v3, :cond_11d

    .line 3651
    const-wide/32 v0, 0x20000000

    and-long v0, p9, v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_10e

    .line 3652
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeStringList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3654
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_10e
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeStringListRequireUtf8(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3650
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_11d
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    goto/16 :goto_1e9

    .line 3643
    :pswitch_124
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_132

    .line 3644
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedBoolList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_1eb

    .line 3645
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_132
    if-nez v8, :cond_13f

    .line 3646
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBoolList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v0, v1

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3645
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_13f
    move-object v0, v1

    goto/16 :goto_1e9

    .line 3635
    :pswitch_142
    move-object v0, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_150

    .line 3636
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFixed32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto/16 :goto_1eb

    .line 3637
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_150
    if-ne v8, v1, :cond_15d

    .line 3638
    move/from16 v3, p4

    move-object v1, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3637
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_15d
    move-object v1, v0

    move v0, v2

    goto/16 :goto_1e9

    .line 3625
    :pswitch_161
    move-object v1, p2

    move/from16 v0, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_16f

    .line 3626
    invoke-static {p2, v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFixed64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_1eb

    .line 3627
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_16f
    if-ne v8, v2, :cond_17c

    .line 3628
    move/from16 v3, p4

    move v2, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3627
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_17c
    move v2, v0

    goto/16 :goto_1e9

    .line 3615
    :pswitch_17f
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_18d

    .line 3616
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_1eb

    .line 3617
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_18d
    if-nez v8, :cond_1e9

    .line 3618
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_1eb

    .line 3605
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :pswitch_199
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_1a6

    .line 3606
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto :goto_1eb

    .line 3607
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_1a6
    if-nez v8, :cond_1b2

    .line 3608
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v0, v1

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_1eb

    .line 3607
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_1b2
    move-object v0, v1

    goto :goto_1e9

    .line 3595
    :pswitch_1b4
    move-object v0, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_1c1

    .line 3596
    invoke-static {p2, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFloatList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto :goto_1eb

    .line 3597
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_1c1
    if-ne v8, v1, :cond_1cd

    .line 3598
    move/from16 v3, p4

    move-object v1, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloatList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_1eb

    .line 3597
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_1cd
    move-object v1, v0

    move v0, v2

    goto :goto_1e9

    .line 3587
    :pswitch_1d0
    move-object v1, p2

    move/from16 v0, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_1dd

    .line 3588
    invoke-static {p2, v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedDoubleList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto :goto_1eb

    .line 3589
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_1dd
    if-ne v8, v2, :cond_1e9

    .line 3590
    move/from16 v3, p4

    move v2, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDoubleList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_1eb

    .line 3725
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_1e9
    :goto_1e9
    move/from16 v2, p3

    .end local p3    # "position":I
    .restart local v2    # "position":I
    :goto_1eb
    return v2

    :pswitch_data_1ec
    .packed-switch 0x12
        :pswitch_1d0
        :pswitch_1b4
        :pswitch_199
        :pswitch_199
        :pswitch_17f
        :pswitch_161
        :pswitch_142
        :pswitch_124
        :pswitch_f2
        :pswitch_d9
        :pswitch_c8
        :pswitch_17f
        :pswitch_98
        :pswitch_142
        :pswitch_161
        :pswitch_77
        :pswitch_51
        :pswitch_1d0
        :pswitch_1b4
        :pswitch_199
        :pswitch_199
        :pswitch_17f
        :pswitch_161
        :pswitch_142
        :pswitch_124
        :pswitch_17f
        :pswitch_98
        :pswitch_142
        :pswitch_161
        :pswitch_77
        :pswitch_51
        :pswitch_2e
    .end packed-switch
.end method

.method private blacklist positionForFieldNumber(I)I
    .registers 3
    .param p1, "number"    # I

    .line 4848
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_e

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_e

    .line 4849
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v0

    return v0

    .line 4851
    :cond_e
    const/4 v0, -0x1

    return v0
.end method

.method private blacklist positionForFieldNumber(II)I
    .registers 4
    .param p1, "number"    # I
    .param p2, "min"    # I

    .line 4855
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_d

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_d

    .line 4856
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v0

    return v0

    .line 4858
    :cond_d
    const/4 v0, -0x1

    return v0
.end method

.method private blacklist presenceMaskAndOffsetAt(I)I
    .registers 4
    .param p1, "pos"    # I

    .line 4660
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v1, p1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method private blacklist readGroupList(Ljava/lang/Object;JLandroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 8
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p6, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "J",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TE;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4647
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p5, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 4648
    invoke-interface {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 4647
    invoke-interface {p4, v0, p5, p6}, Landroid/net/http/internal/com/google/protobuf/Reader;->readGroupList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 4649
    return-void
.end method

.method private blacklist readMessageList(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 9
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p5, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TE;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4635
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p4, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TE;>;"
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4636
    .local v0, "offset":J
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 4637
    invoke-interface {v2, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 4636
    invoke-interface {p3, v2, p4, p5}, Landroid/net/http/internal/com/google/protobuf/Reader;->readMessageList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 4638
    return-void
.end method

.method private blacklist readString(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;)V
    .registers 7
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4605
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 4607
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_2d

    .line 4608
    :cond_12
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->lite:Z

    if-eqz v0, :cond_22

    .line 4611
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_2d

    .line 4615
    :cond_22
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4617
    :goto_2d
    return-void
.end method

.method private blacklist readStringList(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Reader;)V
    .registers 8
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4620
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    .line 4624
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 4620
    if-eqz v0, :cond_15

    .line 4621
    nop

    .line 4622
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-interface {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 4621
    invoke-interface {p3, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readStringListRequireUtf8(Ljava/util/List;)V

    goto :goto_20

    .line 4624
    :cond_15
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-interface {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-interface {p3, v0}, Landroid/net/http/internal/com/google/protobuf/Reader;->readStringList(Ljava/util/List;)V

    .line 4626
    :goto_20
    return-void
.end method

.method private static blacklist reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 598
    .local p0, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 599
    :catch_5
    move-exception v0

    .line 602
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 603
    .local v1, "fields":[Ljava/lang/reflect/Field;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1e

    aget-object v4, v1, v3

    .line 604
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 605
    return-object v4

    .line 603
    .end local v4    # "field":Ljava/lang/reflect/Field;
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 611
    :cond_1e
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Field "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 615
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " not found. Known fields are "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 617
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private blacklist setFieldPresent(Ljava/lang/Object;I)V
    .registers 8
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 4819
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4820
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    .line 4821
    .local v1, "presenceFieldOffset":J
    const-wide/32 v3, 0xfffff

    cmp-long v3, v1, v3

    if-nez v3, :cond_11

    .line 4822
    return-void

    .line 4824
    :cond_11
    ushr-int/lit8 v3, v0, 0x14

    const/4 v4, 0x1

    shl-int v3, v4, v3

    .line 4825
    .local v3, "presenceMask":I
    nop

    .line 4828
    invoke-static {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    or-int/2addr v4, v3

    .line 4825
    invoke-static {p1, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 4829
    return-void
.end method

.method private blacklist setOneofPresent(Ljava/lang/Object;II)V
    .registers 7
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)V"
        }
    .end annotation

    .line 4843
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4844
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    invoke-static {p1, v1, v2, p2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 4845
    return-void
.end method

.method private blacklist slowPositionForFieldNumber(II)I
    .registers 7
    .param p1, "number"    # I
    .param p2, "min"    # I

    .line 4862
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    .line 4863
    .local v0, "max":I
    :goto_7
    if-gt p2, v0, :cond_1e

    .line 4865
    add-int v1, v0, p2

    ushr-int/lit8 v1, v1, 0x1

    .line 4866
    .local v1, "mid":I
    mul-int/lit8 v2, v1, 0x3

    .line 4867
    .local v2, "pos":I
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 4868
    .local v3, "midFieldNumber":I
    if-ne p1, v3, :cond_16

    .line 4870
    return v2

    .line 4872
    :cond_16
    if-ge p1, v3, :cond_1b

    .line 4874
    add-int/lit8 v0, v1, -0x1

    goto :goto_1d

    .line 4877
    :cond_1b
    add-int/lit8 p2, v1, 0x1

    .line 4879
    .end local v1    # "mid":I
    .end local v2    # "pos":I
    .end local v3    # "midFieldNumber":I
    :goto_1d
    goto :goto_7

    .line 4880
    :cond_1e
    const/4 v1, -0x1

    return v1
.end method

.method private static blacklist storeFieldData(Landroid/net/http/internal/com/google/protobuf/FieldInfo;[II[Ljava/lang/Object;)V
    .registers 13
    .param p0, "fi"    # Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .param p1, "buffer"    # [I
    .param p2, "bufferIndex"    # I
    .param p3, "objects"    # [Ljava/lang/Object;

    .line 742
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getOneof()Landroid/net/http/internal/com/google/protobuf/OneofInfo;

    move-result-object v0

    .line 743
    .local v0, "oneof":Landroid/net/http/internal/com/google/protobuf/OneofInfo;
    if-eqz v0, :cond_24

    .line 744
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v1

    add-int/lit8 v1, v1, 0x33

    .line 745
    .local v1, "typeId":I
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/OneofInfo;->getValueField()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 746
    .local v2, "fieldOffset":I
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/OneofInfo;->getCaseField()Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    .line 747
    .local v3, "presenceFieldOffset":I
    const/4 v4, 0x0

    .local v4, "presenceMaskShift":I
    goto :goto_74

    .line 749
    .end local v1    # "typeId":I
    .end local v2    # "fieldOffset":I
    .end local v3    # "presenceFieldOffset":I
    .end local v4    # "presenceMaskShift":I
    :cond_24
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getType()Landroid/net/http/internal/com/google/protobuf/FieldType;

    move-result-object v1

    .line 750
    .local v1, "type":Landroid/net/http/internal/com/google/protobuf/FieldType;
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getField()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 751
    .restart local v2    # "fieldOffset":I
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v3

    .line 752
    .local v3, "typeId":I
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldType;->isList()Z

    move-result v4

    if-nez v4, :cond_5b

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldType;->isMap()Z

    move-result v4

    if-nez v4, :cond_5b

    .line 753
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getPresenceField()Ljava/lang/reflect/Field;

    move-result-object v4

    .line 754
    .local v4, "presenceField":Ljava/lang/reflect/Field;
    if-nez v4, :cond_4b

    .line 755
    const v5, 0xfffff

    .local v5, "presenceFieldOffset":I
    goto :goto_50

    .line 757
    .end local v5    # "presenceFieldOffset":I
    :cond_4b
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v5, v5

    .line 759
    .restart local v5    # "presenceFieldOffset":I
    :goto_50
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getPresenceMask()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v4

    .line 760
    .local v4, "presenceMaskShift":I
    move v1, v3

    move v3, v5

    goto :goto_74

    .line 761
    .end local v4    # "presenceMaskShift":I
    .end local v5    # "presenceFieldOffset":I
    :cond_5b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getCachedSizeField()Ljava/lang/reflect/Field;

    move-result-object v4

    if-nez v4, :cond_67

    .line 762
    const/4 v4, 0x0

    .line 763
    .local v4, "presenceFieldOffset":I
    const/4 v5, 0x0

    move v1, v3

    move v3, v4

    move v4, v5

    .local v5, "presenceMaskShift":I
    goto :goto_74

    .line 765
    .end local v4    # "presenceFieldOffset":I
    .end local v5    # "presenceMaskShift":I
    :cond_67
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getCachedSizeField()Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 766
    .restart local v4    # "presenceFieldOffset":I
    const/4 v5, 0x0

    move v1, v3

    move v3, v4

    move v4, v5

    .line 771
    .local v1, "typeId":I
    .local v3, "presenceFieldOffset":I
    .local v4, "presenceMaskShift":I
    :goto_74
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v5

    aput v5, p1, p2

    .line 772
    add-int/lit8 v5, p2, 0x1

    .line 773
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->isEnforceUtf8()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_86

    const/high16 v6, 0x20000000

    goto :goto_87

    :cond_86
    move v6, v7

    .line 774
    :goto_87
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->isRequired()Z

    move-result v8

    if-eqz v8, :cond_8f

    const/high16 v7, 0x10000000

    :cond_8f
    or-int/2addr v6, v7

    shl-int/lit8 v7, v1, 0x14

    or-int/2addr v6, v7

    or-int/2addr v6, v2

    aput v6, p1, v5

    .line 777
    add-int/lit8 v5, p2, 0x2

    shl-int/lit8 v6, v4, 0x14

    or-int/2addr v6, v3

    aput v6, p1, v5

    .line 779
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getMessageFieldClass()Ljava/lang/Class;

    move-result-object v5

    .line 780
    .local v5, "messageFieldClass":Ljava/lang/Object;
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getMapDefaultEntry()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_cf

    .line 781
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getMapDefaultEntry()Ljava/lang/Object;

    move-result-object v7

    aput-object v7, p3, v6

    .line 782
    if-eqz v5, :cond_bc

    .line 783
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    aput-object v5, p3, v6

    goto :goto_ec

    .line 784
    :cond_bc
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getEnumVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    if-eqz v6, :cond_ec

    .line 785
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getEnumVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v7

    aput-object v7, p3, v6

    goto :goto_ec

    .line 788
    :cond_cf
    if-eqz v5, :cond_da

    .line 789
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    aput-object v5, p3, v6

    goto :goto_ec

    .line 790
    :cond_da
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getEnumVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    if-eqz v6, :cond_ec

    .line 791
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getEnumVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v7

    aput-object v7, p3, v6

    .line 794
    :cond_ec
    :goto_ec
    return-void
.end method

.method private blacklist storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 7
    .param p2, "pos"    # I
    .param p3, "field"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 4269
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4270
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 4271
    return-void
.end method

.method private blacklist storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .param p4, "field"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 4296
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4297
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 4298
    return-void
.end method

.method private static blacklist type(I)I
    .registers 2
    .param p0, "value"    # I

    .line 4664
    const/high16 v0, 0xff00000

    and-int/2addr v0, p0

    ushr-int/lit8 v0, v0, 0x14

    return v0
.end method

.method private blacklist typeAndOffsetAt(I)I
    .registers 4
    .param p1, "pos"    # I

    .line 4656
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v1, p1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private blacklist writeFieldsInAscendingOrder(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 24
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2081
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    const/4 v2, 0x0

    .line 2082
    .local v2, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    const/4 v3, 0x0

    .line 2083
    .local v3, "nextExtension":Ljava/util/Map$Entry;
    iget-boolean v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v4, :cond_25

    .line 2084
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v4, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v4

    .line 2085
    .local v4, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_25

    .line 2086
    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2087
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v3, v5

    check-cast v3, Ljava/util/Map$Entry;

    move-object v7, v2

    goto :goto_26

    .line 2091
    .end local v4    # "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    :cond_25
    move-object v7, v2

    .end local v2    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .local v7, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    :goto_26
    const v2, 0xfffff

    .line 2092
    .local v2, "currentPresenceFieldOffset":I
    const/4 v4, 0x0

    .line 2093
    .local v4, "currentPresenceField":I
    iget-object v5, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v8, v5

    .line 2094
    .local v8, "bufferLength":I
    sget-object v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2095
    .local v9, "unsafe":Lsun/misc/Unsafe;
    const/4 v5, 0x0

    .local v5, "pos":I
    :goto_30
    if-ge v5, v8, :cond_712

    .line 2096
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v11

    .line 2097
    .local v11, "typeAndOffset":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v12

    .line 2098
    .local v12, "number":I
    invoke-static {v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v13

    .line 2100
    .local v13, "fieldType":I
    const/4 v14, 0x0

    .line 2101
    .local v14, "presenceMask":I
    const/16 v15, 0x11

    if-gt v13, v15, :cond_72

    .line 2102
    iget-object v15, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v16, v5, 0x2

    aget v15, v15, v16

    .line 2103
    .local v15, "presenceMaskAndOffset":I
    const/16 v16, 0x1

    const v17, 0xfffff

    and-int v10, v15, v17

    .line 2109
    .local v10, "presenceFieldOffset":I
    if-eq v10, v2, :cond_68

    .line 2110
    move v2, v10

    .line 2112
    move-object/from16 v18, v3

    move/from16 v3, v17

    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .local v18, "nextExtension":Ljava/util/Map$Entry;
    if-ne v2, v3, :cond_5d

    .line 2113
    move/from16 v17, v2

    const/4 v2, 0x0

    goto :goto_64

    .line 2114
    :cond_5d
    move/from16 v17, v2

    .end local v2    # "currentPresenceFieldOffset":I
    .local v17, "currentPresenceFieldOffset":I
    int-to-long v2, v10

    invoke-virtual {v9, v1, v2, v3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    :goto_64
    move v4, v2

    move/from16 v2, v17

    goto :goto_6a

    .line 2109
    .end local v17    # "currentPresenceFieldOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v2    # "currentPresenceFieldOffset":I
    .restart local v3    # "nextExtension":Ljava/util/Map$Entry;
    :cond_68
    move-object/from16 v18, v3

    .line 2117
    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v18    # "nextExtension":Ljava/util/Map$Entry;
    :goto_6a
    ushr-int/lit8 v3, v15, 0x14

    shl-int v14, v16, v3

    move v3, v2

    move-object/from16 v10, v18

    goto :goto_79

    .line 2101
    .end local v10    # "presenceFieldOffset":I
    .end local v15    # "presenceMaskAndOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v3    # "nextExtension":Ljava/util/Map$Entry;
    :cond_72
    move-object/from16 v18, v3

    const/16 v16, 0x1

    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v18    # "nextExtension":Ljava/util/Map$Entry;
    move v3, v2

    move-object/from16 v10, v18

    .line 2121
    .end local v2    # "currentPresenceFieldOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .local v3, "currentPresenceFieldOffset":I
    .local v10, "nextExtension":Ljava/util/Map$Entry;
    :goto_79
    if-eqz v10, :cond_98

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v10}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v2

    if-gt v2, v12, :cond_98

    .line 2122
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v6, v10}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->serializeExtension(Landroid/net/http/internal/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2123
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_95

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_96

    :cond_95
    const/4 v2, 0x0

    :goto_96
    move-object v10, v2

    goto :goto_79

    .line 2125
    :cond_98
    move-object v15, v7

    move/from16 v17, v8

    .end local v7    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v8    # "bufferLength":I
    .local v15, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .local v17, "bufferLength":I
    invoke-static {v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    .line 2127
    .local v7, "offset":J
    packed-switch v13, :pswitch_data_734

    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .local v18, "currentPresenceFieldOffset":I
    goto/16 :goto_708

    .line 2465
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_a6
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_bc

    .line 2466
    nop

    .line 2467
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 2466
    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    goto/16 :goto_708

    .line 2465
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_bc
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    goto/16 :goto_708

    .line 2460
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_c0
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2461
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_708

    .line 2455
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_d1
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2456
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_708

    .line 2450
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_e2
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2451
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_708

    .line 2445
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_f3
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2446
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_708

    .line 2440
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_104
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2441
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_708

    .line 2435
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_115
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2436
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_708

    .line 2430
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_126
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2431
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto/16 :goto_708

    .line 2424
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_139
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2425
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 2426
    .local v2, "value":Ljava/lang/Object;
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2427
    .end local v2    # "value":Ljava/lang/Object;
    goto/16 :goto_708

    .line 2419
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_14e
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2420
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v12, v2, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    goto/16 :goto_708

    .line 2414
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_15f
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2415
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_708

    .line 2409
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_170
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2410
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_708

    .line 2404
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_181
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2405
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_708

    .line 2399
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_192
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2400
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_708

    .line 2394
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1a3
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2395
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_708

    .line 2389
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1b4
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2390
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_708

    .line 2384
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1c5
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2385
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v2

    invoke-interface {v6, v12, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_708

    .line 2379
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1d6
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_708

    .line 2380
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_708

    .line 2376
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1e7
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v6, v12, v2, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeMapHelper(Landroid/net/http/internal/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    .line 2377
    goto/16 :goto_708

    .line 2368
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1f2
    move/from16 v18, v3

    .line 2369
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 2370
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2372
    move/from16 v19, v4

    .end local v4    # "currentPresenceField":I
    .local v19, "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v4

    .line 2368
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2373
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2364
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_20b
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2365
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2364
    move/from16 v4, v16

    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2366
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2360
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_222
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2361
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2360
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2362
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2356
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_239
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2357
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2356
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2358
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2352
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_250
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2353
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2352
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2354
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2348
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_267
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2349
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2348
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2350
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2344
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_27e
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2345
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2344
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2346
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2340
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_295
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2341
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2340
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2342
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2335
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2ac
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2336
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2335
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2338
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2331
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2c3
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2332
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2331
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2333
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2327
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2da
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2328
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2327
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2329
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2323
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2f1
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2324
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2323
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2325
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2319
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_308
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2320
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2319
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2321
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2315
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_31f
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2316
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2315
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2317
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2311
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_336
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2312
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2311
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2313
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2306
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_34d
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2307
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2306
    const/4 v4, 0x0

    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2308
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2302
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_363
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2303
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2302
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2304
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2298
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_379
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2299
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2298
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2300
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2294
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_38f
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2295
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2294
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2296
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2290
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_3a5
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2291
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2290
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2292
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2286
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_3bb
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2287
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2286
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2288
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2282
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_3d1
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2283
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2282
    invoke-static {v2, v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2284
    goto/16 :goto_708

    .line 2275
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_3e4
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2276
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 2277
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2279
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v4

    .line 2275
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2280
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2271
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_3fd
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2272
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2271
    invoke-static {v2, v3, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2273
    goto/16 :goto_708

    .line 2267
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_410
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2268
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2267
    const/4 v4, 0x0

    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2269
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2263
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_426
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2264
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2263
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2265
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2259
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_43c
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2260
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2259
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2261
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2255
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_452
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2256
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2255
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2257
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2251
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_468
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2252
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2251
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2253
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2247
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_47e
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2248
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2247
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2249
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2243
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_494
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2244
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2243
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2245
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2239
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_4aa
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2240
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2239
    invoke-static {v2, v3, v6, v4}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2241
    move/from16 v4, v19

    goto/16 :goto_708

    .line 2232
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_4c0
    move/from16 v18, v3

    move/from16 v19, v4

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .local v2, "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    .local v5, "presenceMask":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_4df

    .line 2234
    nop

    .line 2235
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 2234
    invoke-interface {v6, v12, v14, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2232
    :cond_4df
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2226
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_4e6
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_4ff

    .line 2228
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .local v0, "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2226
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_4ff
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2220
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_507
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_522

    .line 2222
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2220
    :cond_522
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2214
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_529
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_542

    .line 2216
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2214
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_542
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2208
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_54a
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_565

    .line 2210
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2208
    :cond_565
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2202
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_56c
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_584

    .line 2204
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2202
    :cond_584
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2196
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_58b
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_5a3

    .line 2198
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2196
    :cond_5a3
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2190
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_5aa
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_5c4

    .line 2192
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2190
    :cond_5c4
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2183
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_5cb
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_5e7

    .line 2185
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    .line 2186
    .local v14, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    invoke-interface {v6, v12, v14, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2187
    .end local v14    # "value":Ljava/lang/Object;
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2183
    :cond_5e7
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2177
    .end local v2    # "pos":I
    .local v5, "pos":I
    .local v14, "presenceMask":I
    :pswitch_5ee
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_604

    .line 2179
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v12, v14, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2177
    :cond_604
    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2171
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_609
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_61f

    .line 2173
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2171
    :cond_61f
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2165
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_626
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_63e

    .line 2167
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2165
    :cond_63e
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2159
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_645
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_65e

    .line 2161
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2159
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_65e
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2153
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_666
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_681

    .line 2155
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2153
    :cond_681
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_708

    .line 2147
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_688
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_6a1

    .line 2149
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2147
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_6a1
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_708

    .line 2141
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_6a9
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_6c4

    .line 2143
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto :goto_708

    .line 2141
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_6c4
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto :goto_708

    .line 2135
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_6cb
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_6e5

    .line 2137
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v0

    invoke-interface {v6, v12, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto :goto_708

    .line 2135
    :cond_6e5
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto :goto_708

    .line 2129
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_6eb
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    move/from16 v20, v5

    move v5, v2

    move/from16 v2, v20

    .local v2, "presenceMask":I
    .local v5, "pos":I
    if-eqz v14, :cond_705

    .line 2131
    move v14, v2

    move/from16 v18, v3

    .end local v2    # "presenceMask":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v14    # "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    goto :goto_708

    .line 2129
    .end local v14    # "presenceMask":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "presenceMask":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_705
    move v14, v2

    move/from16 v18, v3

    .line 2095
    .end local v2    # "presenceMask":I
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v7    # "offset":J
    .end local v11    # "typeAndOffset":I
    .end local v12    # "number":I
    .end local v13    # "fieldType":I
    .restart local v18    # "currentPresenceFieldOffset":I
    :cond_708
    :goto_708
    add-int/lit8 v5, v5, 0x3

    move-object v3, v10

    move-object v7, v15

    move/from16 v8, v17

    move/from16 v2, v18

    goto/16 :goto_30

    .end local v10    # "nextExtension":Ljava/util/Map$Entry;
    .end local v15    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v17    # "bufferLength":I
    .end local v18    # "currentPresenceFieldOffset":I
    .local v2, "currentPresenceFieldOffset":I
    .local v3, "nextExtension":Ljava/util/Map$Entry;
    .local v7, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .restart local v8    # "bufferLength":I
    :cond_712
    move-object/from16 v18, v3

    move-object v15, v7

    move/from16 v17, v8

    .line 2475
    .end local v5    # "pos":I
    .end local v7    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v8    # "bufferLength":I
    .restart local v15    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .restart local v17    # "bufferLength":I
    :goto_717
    if-eqz v3, :cond_72e

    .line 2476
    iget-object v5, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v5, v6, v3}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->serializeExtension(Landroid/net/http/internal/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2477
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_72b

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    goto :goto_72c

    :cond_72b
    const/4 v5, 0x0

    :goto_72c
    move-object v3, v5

    goto :goto_717

    .line 2479
    :cond_72e
    iget-object v5, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v5, v1, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2480
    return-void

    :pswitch_data_734
    .packed-switch 0x0
        :pswitch_6eb
        :pswitch_6cb
        :pswitch_6a9
        :pswitch_688
        :pswitch_666
        :pswitch_645
        :pswitch_626
        :pswitch_609
        :pswitch_5ee
        :pswitch_5cb
        :pswitch_5aa
        :pswitch_58b
        :pswitch_56c
        :pswitch_54a
        :pswitch_529
        :pswitch_507
        :pswitch_4e6
        :pswitch_4c0
        :pswitch_4aa
        :pswitch_494
        :pswitch_47e
        :pswitch_468
        :pswitch_452
        :pswitch_43c
        :pswitch_426
        :pswitch_410
        :pswitch_3fd
        :pswitch_3e4
        :pswitch_3d1
        :pswitch_3bb
        :pswitch_3a5
        :pswitch_38f
        :pswitch_379
        :pswitch_363
        :pswitch_34d
        :pswitch_336
        :pswitch_31f
        :pswitch_308
        :pswitch_2f1
        :pswitch_2da
        :pswitch_2c3
        :pswitch_2ac
        :pswitch_295
        :pswitch_27e
        :pswitch_267
        :pswitch_250
        :pswitch_239
        :pswitch_222
        :pswitch_20b
        :pswitch_1f2
        :pswitch_1e7
        :pswitch_1d6
        :pswitch_1c5
        :pswitch_1b4
        :pswitch_1a3
        :pswitch_192
        :pswitch_181
        :pswitch_170
        :pswitch_15f
        :pswitch_14e
        :pswitch_139
        :pswitch_126
        :pswitch_115
        :pswitch_104
        :pswitch_f3
        :pswitch_e2
        :pswitch_d1
        :pswitch_c0
        :pswitch_a6
    .end packed-switch
.end method

.method private blacklist writeFieldsInDescendingOrder(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 13
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2484
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2486
    const/4 v0, 0x0

    .line 2487
    .local v0, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    const/4 v1, 0x0

    .line 2488
    .local v1, "nextExtension":Ljava/util/Map$Entry;
    iget-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_22

    .line 2489
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v2

    .line 2490
    .local v2, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22

    .line 2491
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2492
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Ljava/util/Map$Entry;

    .line 2496
    .end local v2    # "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    :cond_22
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x3

    .local v2, "pos":I
    :goto_27
    const/4 v3, 0x0

    if-ltz v2, :cond_5b1

    .line 2497
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v4

    .line 2498
    .local v4, "typeAndOffset":I
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2501
    .local v5, "number":I
    :goto_32
    if-eqz v1, :cond_51

    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v6

    if-le v6, v5, :cond_51

    .line 2502
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, p2, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->serializeExtension(Landroid/net/http/internal/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2503
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    goto :goto_4f

    :cond_4e
    move-object v6, v3

    :goto_4f
    move-object v1, v6

    goto :goto_32

    .line 2506
    :cond_51
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    packed-switch v3, :pswitch_data_5ca

    goto/16 :goto_5ad

    .line 2917
    :pswitch_5c
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2918
    nop

    .line 2920
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2921
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v6

    .line 2918
    invoke-interface {p2, v5, v3, v6}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    goto/16 :goto_5ad

    .line 2912
    :pswitch_74
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2913
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_5ad

    .line 2907
    :pswitch_87
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2908
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_5ad

    .line 2902
    :pswitch_9a
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2903
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_5ad

    .line 2897
    :pswitch_ad
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2898
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_5ad

    .line 2892
    :pswitch_c0
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2893
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_5ad

    .line 2887
    :pswitch_d3
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2888
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_5ad

    .line 2881
    :pswitch_e6
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2882
    nop

    .line 2883
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 2882
    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto/16 :goto_5ad

    .line 2875
    :pswitch_fc
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2876
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2877
    .local v3, "value":Ljava/lang/Object;
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v3, v6}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2878
    .end local v3    # "value":Ljava/lang/Object;
    goto/16 :goto_5ad

    .line 2870
    :pswitch_113
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2871
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v5, v3, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    goto/16 :goto_5ad

    .line 2865
    :pswitch_126
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2866
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_5ad

    .line 2860
    :pswitch_139
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2861
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_5ad

    .line 2855
    :pswitch_14c
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2856
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_5ad

    .line 2850
    :pswitch_15f
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2851
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_5ad

    .line 2845
    :pswitch_172
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2846
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_5ad

    .line 2840
    :pswitch_185
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2841
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_5ad

    .line 2835
    :pswitch_198
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2836
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_5ad

    .line 2830
    :pswitch_1ab
    invoke-direct {p0, p1, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2831
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_5ad

    .line 2827
    :pswitch_1be
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, p2, v5, v3, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeMapHelper(Landroid/net/http/internal/com/google/protobuf/Writer;ILjava/lang/Object;I)V

    .line 2828
    goto/16 :goto_5ad

    .line 2819
    :pswitch_1cb
    nop

    .line 2820
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2821
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2823
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v7

    .line 2819
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2824
    goto/16 :goto_5ad

    .line 2812
    :pswitch_1e3
    nop

    .line 2813
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2814
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2812
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2817
    goto/16 :goto_5ad

    .line 2805
    :pswitch_1f7
    nop

    .line 2806
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2807
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2805
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2810
    goto/16 :goto_5ad

    .line 2798
    :pswitch_20b
    nop

    .line 2799
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2800
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2798
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2803
    goto/16 :goto_5ad

    .line 2791
    :pswitch_21f
    nop

    .line 2792
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2793
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2791
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2796
    goto/16 :goto_5ad

    .line 2784
    :pswitch_233
    nop

    .line 2785
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2786
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2784
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2789
    goto/16 :goto_5ad

    .line 2777
    :pswitch_247
    nop

    .line 2778
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2779
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2777
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2782
    goto/16 :goto_5ad

    .line 2770
    :pswitch_25b
    nop

    .line 2771
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2772
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2770
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2775
    goto/16 :goto_5ad

    .line 2762
    :pswitch_26f
    nop

    .line 2763
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2764
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2762
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2768
    goto/16 :goto_5ad

    .line 2755
    :pswitch_283
    nop

    .line 2756
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2757
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2755
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2760
    goto/16 :goto_5ad

    .line 2748
    :pswitch_297
    nop

    .line 2749
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2750
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2748
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2753
    goto/16 :goto_5ad

    .line 2741
    :pswitch_2ab
    nop

    .line 2742
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2743
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2741
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2746
    goto/16 :goto_5ad

    .line 2734
    :pswitch_2bf
    nop

    .line 2735
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2736
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2734
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2739
    goto/16 :goto_5ad

    .line 2727
    :pswitch_2d3
    nop

    .line 2728
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2729
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2727
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2732
    goto/16 :goto_5ad

    .line 2720
    :pswitch_2e7
    nop

    .line 2721
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2722
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 2720
    invoke-static {v3, v7, p2, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2725
    goto/16 :goto_5ad

    .line 2713
    :pswitch_2fb
    nop

    .line 2714
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2715
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2713
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2718
    goto/16 :goto_5ad

    .line 2706
    :pswitch_30f
    nop

    .line 2707
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2708
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2706
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2711
    goto/16 :goto_5ad

    .line 2699
    :pswitch_323
    nop

    .line 2700
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2701
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2699
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2704
    goto/16 :goto_5ad

    .line 2692
    :pswitch_337
    nop

    .line 2693
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2694
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2692
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2697
    goto/16 :goto_5ad

    .line 2685
    :pswitch_34b
    nop

    .line 2686
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2687
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2685
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2690
    goto/16 :goto_5ad

    .line 2678
    :pswitch_35f
    nop

    .line 2679
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2680
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2678
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2683
    goto/16 :goto_5ad

    .line 2672
    :pswitch_373
    nop

    .line 2673
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2674
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2672
    invoke-static {v3, v6, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2676
    goto/16 :goto_5ad

    .line 2665
    :pswitch_387
    nop

    .line 2666
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2667
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2669
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v7

    .line 2665
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2670
    goto/16 :goto_5ad

    .line 2659
    :pswitch_39f
    nop

    .line 2660
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2661
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2659
    invoke-static {v3, v6, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2663
    goto/16 :goto_5ad

    .line 2652
    :pswitch_3b3
    nop

    .line 2653
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2654
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2652
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2657
    goto/16 :goto_5ad

    .line 2645
    :pswitch_3c7
    nop

    .line 2646
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2647
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2645
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2650
    goto/16 :goto_5ad

    .line 2638
    :pswitch_3db
    nop

    .line 2639
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2640
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2638
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2643
    goto/16 :goto_5ad

    .line 2631
    :pswitch_3ef
    nop

    .line 2632
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2633
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2631
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2636
    goto/16 :goto_5ad

    .line 2624
    :pswitch_403
    nop

    .line 2625
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2626
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2624
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2629
    goto/16 :goto_5ad

    .line 2617
    :pswitch_417
    nop

    .line 2618
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2619
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2617
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2622
    goto/16 :goto_5ad

    .line 2610
    :pswitch_42b
    nop

    .line 2611
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2612
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2610
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2615
    goto/16 :goto_5ad

    .line 2603
    :pswitch_43f
    nop

    .line 2604
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 2605
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2603
    invoke-static {v3, v6, p2, v7}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 2608
    goto/16 :goto_5ad

    .line 2595
    :pswitch_453
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2596
    nop

    .line 2598
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2599
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v6

    .line 2596
    invoke-interface {p2, v5, v3, v6}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    goto/16 :goto_5ad

    .line 2590
    :pswitch_46b
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2591
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_5ad

    .line 2585
    :pswitch_47e
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2586
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_5ad

    .line 2580
    :pswitch_491
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2581
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_5ad

    .line 2575
    :pswitch_4a4
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2576
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_5ad

    .line 2570
    :pswitch_4b7
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2571
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_5ad

    .line 2565
    :pswitch_4ca
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2566
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_5ad

    .line 2559
    :pswitch_4dd
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2560
    nop

    .line 2561
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 2560
    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto/16 :goto_5ad

    .line 2553
    :pswitch_4f3
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2554
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2555
    .restart local v3    # "value":Ljava/lang/Object;
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v3, v6}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 2556
    .end local v3    # "value":Ljava/lang/Object;
    goto/16 :goto_5ad

    .line 2548
    :pswitch_50a
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2549
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v5, v3, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    goto/16 :goto_5ad

    .line 2543
    :pswitch_51d
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2544
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_5ad

    .line 2538
    :pswitch_530
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2539
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    goto :goto_5ad

    .line 2533
    :pswitch_542
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2534
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    goto :goto_5ad

    .line 2528
    :pswitch_554
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2529
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    goto :goto_5ad

    .line 2523
    :pswitch_566
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2524
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    goto :goto_5ad

    .line 2518
    :pswitch_578
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2519
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    goto :goto_5ad

    .line 2513
    :pswitch_58a
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2514
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-interface {p2, v5, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    goto :goto_5ad

    .line 2508
    :pswitch_59c
    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_5ad

    .line 2509
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    .line 2496
    .end local v4    # "typeAndOffset":I
    .end local v5    # "number":I
    :cond_5ad
    :goto_5ad
    add-int/lit8 v2, v2, -0x3

    goto/16 :goto_27

    .line 2928
    .end local v2    # "pos":I
    :cond_5b1
    :goto_5b1
    if-eqz v1, :cond_5c8

    .line 2929
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, p2, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->serializeExtension(Landroid/net/http/internal/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2930
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_5c6

    :cond_5c5
    move-object v2, v3

    :goto_5c6
    move-object v1, v2

    goto :goto_5b1

    .line 2932
    :cond_5c8
    return-void

    nop

    :pswitch_data_5ca
    .packed-switch 0x0
        :pswitch_59c
        :pswitch_58a
        :pswitch_578
        :pswitch_566
        :pswitch_554
        :pswitch_542
        :pswitch_530
        :pswitch_51d
        :pswitch_50a
        :pswitch_4f3
        :pswitch_4dd
        :pswitch_4ca
        :pswitch_4b7
        :pswitch_4a4
        :pswitch_491
        :pswitch_47e
        :pswitch_46b
        :pswitch_453
        :pswitch_43f
        :pswitch_42b
        :pswitch_417
        :pswitch_403
        :pswitch_3ef
        :pswitch_3db
        :pswitch_3c7
        :pswitch_3b3
        :pswitch_39f
        :pswitch_387
        :pswitch_373
        :pswitch_35f
        :pswitch_34b
        :pswitch_337
        :pswitch_323
        :pswitch_30f
        :pswitch_2fb
        :pswitch_2e7
        :pswitch_2d3
        :pswitch_2bf
        :pswitch_2ab
        :pswitch_297
        :pswitch_283
        :pswitch_26f
        :pswitch_25b
        :pswitch_247
        :pswitch_233
        :pswitch_21f
        :pswitch_20b
        :pswitch_1f7
        :pswitch_1e3
        :pswitch_1cb
        :pswitch_1be
        :pswitch_1ab
        :pswitch_198
        :pswitch_185
        :pswitch_172
        :pswitch_15f
        :pswitch_14c
        :pswitch_139
        :pswitch_126
        :pswitch_113
        :pswitch_fc
        :pswitch_e6
        :pswitch_d3
        :pswitch_c0
        :pswitch_ad
        :pswitch_9a
        :pswitch_87
        :pswitch_74
        :pswitch_5c
    .end packed-switch
.end method

.method private blacklist writeMapHelper(Landroid/net/http/internal/com/google/protobuf/Writer;ILjava/lang/Object;I)V
    .registers 7
    .param p1, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p2, "number"    # I
    .param p3, "mapField"    # Ljava/lang/Object;
    .param p4, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "I",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2937
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    if-eqz p3, :cond_15

    .line 2938
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 2940
    invoke-direct {p0, p4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 2941
    invoke-interface {v1, p3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 2938
    invoke-interface {p1, p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 2943
    :cond_15
    return-void
.end method

.method private blacklist writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4597
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 4598
    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-interface {p3, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    goto :goto_11

    .line 4600
    :cond_b
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p3, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 4602
    :goto_11
    return-void
.end method

.method private blacklist writeUnknownInMessageTo(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 5
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2947
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2948
    return-void
.end method


# virtual methods
.method public blacklist equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation

    .line 804
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    .line 805
    .local v0, "bufferLength":I
    const/4 v1, 0x0

    .local v1, "pos":I
    :goto_4
    const/4 v2, 0x0

    if-ge v1, v0, :cond_11

    .line 806
    invoke-direct {p0, p1, p2, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->equals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_e

    .line 807
    return v2

    .line 805
    :cond_e
    add-int/lit8 v1, v1, 0x3

    goto :goto_4

    .line 811
    .end local v1    # "pos":I
    :cond_11
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 812
    .local v1, "messageUnknown":Ljava/lang/Object;
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v3, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 813
    .local v3, "otherUnknown":Ljava/lang/Object;
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24

    .line 814
    return v2

    .line 817
    :cond_24
    iget-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_39

    .line 818
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v2

    .line 819
    .local v2, "messageExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v4, p2}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v4

    .line 820
    .local v4, "otherExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    invoke-virtual {v2, v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result v5

    return v5

    .line 822
    .end local v2    # "messageExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    .end local v4    # "otherExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    :cond_39
    const/4 v2, 0x1

    return v2
.end method

.method blacklist getSchemaSize()I
    .registers 2

    .line 4884
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public blacklist getSerializedSize(Ljava/lang/Object;)I
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 1468
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1470
    .local v2, "size":I
    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 1471
    .local v6, "unsafe":Lsun/misc/Unsafe;
    const v3, 0xfffff

    .line 1472
    .local v3, "currentPresenceFieldOffset":I
    const/4 v4, 0x0

    .line 1473
    .local v4, "currentPresenceField":I
    const/4 v5, 0x0

    move v7, v2

    move v2, v5

    .local v2, "i":I
    .local v7, "size":I
    :goto_e
    iget-object v5, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v5, v5

    if-ge v2, v5, :cond_70d

    .line 1474
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v8

    .line 1475
    .local v8, "typeAndOffset":I
    invoke-static {v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v9

    .line 1476
    .local v9, "fieldType":I
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v10

    .line 1478
    .local v10, "number":I
    const/4 v5, 0x0

    .line 1479
    .local v5, "presenceMask":I
    iget-object v11, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v12, v2, 0x2

    aget v11, v11, v12

    .line 1480
    .local v11, "presenceMaskAndOffset":I
    const v12, 0xfffff

    and-int v13, v11, v12

    .line 1481
    .local v13, "presenceOrCachedSizeFieldOffset":I
    const/16 v14, 0x11

    const/16 v16, 0x1

    if-gt v9, v14, :cond_4a

    .line 1486
    if-eq v13, v3, :cond_43

    .line 1487
    move v3, v13

    .line 1489
    if-ne v3, v12, :cond_3a

    .line 1490
    move v12, v4

    move v14, v5

    const/4 v4, 0x0

    goto :goto_41

    .line 1491
    :cond_3a
    move v12, v4

    move v14, v5

    .end local v4    # "currentPresenceField":I
    .end local v5    # "presenceMask":I
    .local v12, "currentPresenceField":I
    .local v14, "presenceMask":I
    int-to-long v4, v3

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :goto_41
    nop

    .end local v12    # "currentPresenceField":I
    .restart local v4    # "currentPresenceField":I
    goto :goto_45

    .line 1486
    .end local v14    # "presenceMask":I
    .restart local v5    # "presenceMask":I
    :cond_43
    move v12, v4

    move v14, v5

    .line 1494
    .end local v5    # "presenceMask":I
    .restart local v14    # "presenceMask":I
    :goto_45
    ushr-int/lit8 v5, v11, 0x14

    shl-int v5, v16, v5

    .end local v14    # "presenceMask":I
    .restart local v5    # "presenceMask":I
    goto :goto_4c

    .line 1481
    :cond_4a
    move v12, v4

    move v14, v5

    .line 1497
    :goto_4c
    move v14, v7

    move/from16 v17, v8

    .end local v7    # "size":I
    .end local v8    # "typeAndOffset":I
    .local v14, "size":I
    .local v17, "typeAndOffset":I
    invoke-static/range {v17 .. v17}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    .line 1500
    .local v7, "offset":J
    sget-object v12, Landroid/net/http/internal/com/google/protobuf/FieldType;->DOUBLE_LIST_PACKED:Landroid/net/http/internal/com/google/protobuf/FieldType;

    .line 1499
    invoke-virtual {v12}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v12

    if-lt v9, v12, :cond_65

    sget-object v12, Landroid/net/http/internal/com/google/protobuf/FieldType;->SINT64_LIST_PACKED:Landroid/net/http/internal/com/google/protobuf/FieldType;

    .line 1500
    invoke-virtual {v12}, Landroid/net/http/internal/com/google/protobuf/FieldType;->id()I

    move-result v12

    if-gt v9, v12, :cond_65

    .line 1501
    move v12, v13

    goto :goto_66

    .line 1502
    :cond_65
    const/4 v12, 0x0

    :goto_66
    nop

    .line 1504
    .local v12, "cachedSizeOffset":I
    const/4 v15, 0x0

    move/from16 v18, v13

    move/from16 v19, v14

    .end local v13    # "presenceOrCachedSizeFieldOffset":I
    .end local v14    # "size":I
    .local v18, "presenceOrCachedSizeFieldOffset":I
    .local v19, "size":I
    const-wide/16 v13, 0x0

    packed-switch v9, :pswitch_data_728

    goto/16 :goto_707

    .line 2039
    :pswitch_73
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2040
    nop

    .line 2043
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 2044
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    .line 2041
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .local v13, "size":I
    goto/16 :goto_709

    .line 2034
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_8d
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2035
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2029
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_a0
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2030
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2024
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_b3
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v15

    if-eqz v15, :cond_707

    .line 2025
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2019
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_c2
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2020
    const/4 v13, 0x0

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2014
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_d2
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2015
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2009
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_e5
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2010
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 2002
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_f8
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 2003
    nop

    .line 2005
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 2004
    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1996
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_10e
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1997
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1998
    .local v13, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v14

    add-int v13, v19, v14

    .line 1999
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1986
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_125
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1987
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1988
    .local v13, "value":Ljava/lang/Object;
    instance-of v14, v13, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v14, :cond_13d

    .line 1989
    move-object v14, v13

    check-cast v14, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v10, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v14

    add-int v14, v19, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto :goto_146

    .line 1991
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :cond_13d
    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    invoke-static {v10, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v14

    add-int v14, v19, v14

    .line 1993
    .end local v13    # "value":Ljava/lang/Object;
    .end local v19    # "size":I
    .restart local v14    # "size":I
    :goto_146
    move v7, v14

    goto/16 :goto_709

    .line 1981
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_149
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1982
    move/from16 v13, v16

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .local v13, "size":I
    goto/16 :goto_709

    .line 1976
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_15a
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1977
    const/4 v13, 0x0

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1971
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_16a
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v15

    if-eqz v15, :cond_707

    .line 1972
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1966
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_179
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1967
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1961
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_18c
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1962
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1956
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_19f
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1957
    invoke-static {v1, v7, v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1951
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1b2
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1952
    invoke-static {v10, v15}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1946
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1c1
    invoke-direct {v0, v1, v10, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1947
    const-wide/16 v13, 0x0

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1941
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1d2
    iget-object v13, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    .line 1943
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v15

    .line 1942
    invoke-interface {v13, v10, v14, v15}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v13

    add-int v13, v19, v13

    .line 1944
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1933
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1e5
    nop

    .line 1936
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1937
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    .line 1934
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    .line 1938
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1918
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1f9
    nop

    .line 1920
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1919
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1921
    .local v13, "fieldSize":I
    if-lez v13, :cond_707

    .line 1922
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_20e

    .line 1923
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1925
    :cond_20e
    nop

    .line 1926
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1927
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1902
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_21e
    nop

    .line 1904
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1903
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1905
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1906
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_233

    .line 1907
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1909
    :cond_233
    nop

    .line 1910
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1911
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1886
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_243
    nop

    .line 1888
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1887
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1889
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1890
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_258

    .line 1891
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1893
    :cond_258
    nop

    .line 1894
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1895
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1870
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_268
    nop

    .line 1872
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1871
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1873
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1874
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_27d

    .line 1875
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1877
    :cond_27d
    nop

    .line 1878
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1879
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1854
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_28d
    nop

    .line 1856
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1855
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1857
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1858
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_2a2

    .line 1859
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1861
    :cond_2a2
    nop

    .line 1862
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1863
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1838
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_2b2
    nop

    .line 1840
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1839
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1841
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1842
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_2c7

    .line 1843
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1845
    :cond_2c7
    nop

    .line 1846
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1847
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1822
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_2d7
    nop

    .line 1824
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1823
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeBoolListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1825
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1826
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_2ec

    .line 1827
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1829
    :cond_2ec
    nop

    .line 1830
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1831
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1806
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_2fc
    nop

    .line 1808
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1807
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1809
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1810
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_311

    .line 1811
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1813
    :cond_311
    nop

    .line 1814
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1815
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1790
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_321
    nop

    .line 1792
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1791
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1793
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1794
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_336

    .line 1795
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1797
    :cond_336
    nop

    .line 1798
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1799
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1774
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_346
    nop

    .line 1776
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1775
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1777
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1778
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_35b

    .line 1779
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1781
    :cond_35b
    nop

    .line 1782
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1783
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1758
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_36b
    nop

    .line 1760
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1759
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1761
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1762
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_380

    .line 1763
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1765
    :cond_380
    nop

    .line 1766
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1767
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1742
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_390
    nop

    .line 1744
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1743
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1745
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1746
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_3a5

    .line 1747
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1749
    :cond_3a5
    nop

    .line 1750
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1751
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1726
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_3b5
    nop

    .line 1728
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1727
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1729
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1730
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_3ca

    .line 1731
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1733
    :cond_3ca
    nop

    .line 1734
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1735
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1710
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_3da
    nop

    .line 1712
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1711
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1713
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_707

    .line 1714
    iget-boolean v14, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_3ef

    .line 1715
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1717
    :cond_3ef
    nop

    .line 1718
    invoke-static {v10}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1719
    invoke-static {v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_709

    .line 1704
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_3ff
    nop

    .line 1706
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1705
    const/4 v14, 0x0

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1707
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1699
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_410
    const/4 v14, 0x0

    .line 1701
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1700
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1702
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1694
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_420
    const/4 v14, 0x0

    .line 1696
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1695
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1697
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1689
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_430
    const/4 v14, 0x0

    .line 1691
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1690
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1692
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1684
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_440
    const/4 v14, 0x0

    .line 1686
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1685
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeEnumList(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1687
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1679
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_450
    const/4 v14, 0x0

    .line 1681
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1680
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1682
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1674
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_460
    nop

    .line 1676
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1675
    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeByteStringList(ILjava/util/List;)I

    move-result v13

    add-int v13, v19, v13

    .line 1677
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1669
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_470
    nop

    .line 1671
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    .line 1670
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    .line 1672
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1665
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_484
    nop

    .line 1666
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeStringList(ILjava/util/List;)I

    move-result v13

    add-int v13, v19, v13

    .line 1667
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1660
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_494
    nop

    .line 1662
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1661
    const/4 v14, 0x0

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeBoolList(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1663
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1655
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4a5
    const/4 v14, 0x0

    .line 1657
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1656
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1658
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1650
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4b5
    const/4 v14, 0x0

    .line 1652
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1651
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1653
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1645
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4c5
    const/4 v14, 0x0

    .line 1647
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1646
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1648
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1640
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4d5
    const/4 v14, 0x0

    .line 1642
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1641
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1643
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1635
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4e5
    const/4 v14, 0x0

    .line 1637
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1636
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1638
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1630
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4f5
    const/4 v14, 0x0

    .line 1632
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1631
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1633
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1625
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_505
    const/4 v14, 0x0

    .line 1627
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1626
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1628
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1615
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_515
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1617
    nop

    .line 1620
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 1621
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    .line 1618
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_709

    .line 1609
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_52f
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_544

    .line 1611
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .local v0, "size":I
    goto/16 :goto_709

    .line 1609
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_544
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1603
    :pswitch_548
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_55f

    .line 1605
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1603
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_55f
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1597
    :pswitch_563
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v15

    if-eqz v15, :cond_578

    .line 1599
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1597
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_578
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_707

    .line 1591
    :pswitch_57e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_596

    .line 1593
    const/4 v14, 0x0

    invoke-static {v10, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1591
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_596
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_707

    .line 1585
    :pswitch_59c
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_5b5

    .line 1587
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1585
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_5b5
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1579
    :pswitch_5b9
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_5d0

    .line 1581
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1579
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_5d0
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1572
    :pswitch_5d4
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_5ed

    .line 1574
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1575
    .local v0, "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-static {v10, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v13

    add-int v0, v19, v13

    .line 1576
    .end local v19    # "size":I
    .local v0, "size":I
    move v7, v0

    move-object/from16 v0, p0

    goto/16 :goto_709

    .line 1572
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_5ed
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1565
    :pswitch_5f1
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1567
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1568
    .local v13, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v14

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v14

    add-int v13, v19, v14

    .line 1569
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_709

    .line 1554
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_60a
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_630

    .line 1556
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 1557
    .local v0, "value":Ljava/lang/Object;
    instance-of v13, v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v13, :cond_622

    .line 1558
    move-object v13, v0

    check-cast v13, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v13

    add-int v13, v19, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto :goto_62b

    .line 1560
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :cond_622
    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v13

    add-int v13, v19, v13

    .line 1562
    .end local v0    # "value":Ljava/lang/Object;
    .end local v19    # "size":I
    .restart local v13    # "size":I
    :goto_62b
    move-object/from16 v0, p0

    move v7, v13

    goto/16 :goto_709

    .line 1554
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :cond_630
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1548
    :pswitch_634
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_64a

    .line 1550
    const/4 v13, 0x1

    invoke-static {v10, v13}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .local v0, "size":I
    goto/16 :goto_709

    .line 1548
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_64a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_707

    .line 1542
    :pswitch_650
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_668

    .line 1544
    const/4 v14, 0x0

    invoke-static {v10, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1542
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_668
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_707

    .line 1536
    :pswitch_66e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v15

    if-eqz v15, :cond_685

    .line 1538
    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1536
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_685
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_707

    .line 1530
    :pswitch_68b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_6a4

    .line 1532
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_709

    .line 1530
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_6a4
    move-object/from16 v0, p0

    goto/16 :goto_707

    .line 1524
    :pswitch_6a8
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_6be

    .line 1526
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_709

    .line 1524
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_6be
    move-object/from16 v0, p0

    goto :goto_707

    .line 1518
    :pswitch_6c1
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_6d7

    .line 1520
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_709

    .line 1518
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_6d7
    move-object/from16 v0, p0

    goto :goto_707

    .line 1512
    :pswitch_6da
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_6ee

    .line 1514
    invoke-static {v10, v15}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_709

    .line 1512
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_6ee
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_707

    .line 1506
    :pswitch_6f3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_707

    .line 1508
    const-wide/16 v13, 0x0

    invoke-static {v10, v13, v14}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto :goto_709

    .line 1473
    .end local v5    # "presenceMask":I
    .end local v7    # "offset":J
    .end local v9    # "fieldType":I
    .end local v10    # "number":I
    .end local v11    # "presenceMaskAndOffset":I
    .end local v12    # "cachedSizeOffset":I
    .end local v13    # "size":I
    .end local v17    # "typeAndOffset":I
    .end local v18    # "presenceOrCachedSizeFieldOffset":I
    .restart local v19    # "size":I
    :cond_707
    :goto_707
    move/from16 v7, v19

    .end local v19    # "size":I
    .local v7, "size":I
    :goto_709
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_e

    :cond_70d
    move v12, v4

    move/from16 v19, v7

    .line 2052
    .end local v2    # "i":I
    .end local v4    # "currentPresenceField":I
    .end local v7    # "size":I
    .local v12, "currentPresenceField":I
    .restart local v19    # "size":I
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getUnknownFieldsSerializedSize(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v2

    add-int v7, v19, v2

    .line 2054
    .end local v19    # "size":I
    .restart local v7    # "size":I
    iget-boolean v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_727

    .line 2055
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getSerializedSize()I

    move-result v2

    add-int/2addr v7, v2

    .line 2058
    :cond_727
    return v7

    :pswitch_data_728
    .packed-switch 0x0
        :pswitch_6f3
        :pswitch_6da
        :pswitch_6c1
        :pswitch_6a8
        :pswitch_68b
        :pswitch_66e
        :pswitch_650
        :pswitch_634
        :pswitch_60a
        :pswitch_5f1
        :pswitch_5d4
        :pswitch_5b9
        :pswitch_59c
        :pswitch_57e
        :pswitch_563
        :pswitch_548
        :pswitch_52f
        :pswitch_515
        :pswitch_505
        :pswitch_4f5
        :pswitch_4e5
        :pswitch_4d5
        :pswitch_4c5
        :pswitch_4b5
        :pswitch_4a5
        :pswitch_494
        :pswitch_484
        :pswitch_470
        :pswitch_460
        :pswitch_450
        :pswitch_440
        :pswitch_430
        :pswitch_420
        :pswitch_410
        :pswitch_3ff
        :pswitch_3da
        :pswitch_3b5
        :pswitch_390
        :pswitch_36b
        :pswitch_346
        :pswitch_321
        :pswitch_2fc
        :pswitch_2d7
        :pswitch_2b2
        :pswitch_28d
        :pswitch_268
        :pswitch_243
        :pswitch_21e
        :pswitch_1f9
        :pswitch_1e5
        :pswitch_1d2
        :pswitch_1c1
        :pswitch_1b2
        :pswitch_19f
        :pswitch_18c
        :pswitch_179
        :pswitch_16a
        :pswitch_15a
        :pswitch_149
        :pswitch_125
        :pswitch_10e
        :pswitch_f8
        :pswitch_e5
        :pswitch_d2
        :pswitch_c2
        :pswitch_b3
        :pswitch_a0
        :pswitch_8d
        :pswitch_73
    .end packed-switch
.end method

.method public blacklist hashCode(Ljava/lang/Object;)I
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 957
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const/4 v0, 0x0

    .line 958
    .local v0, "hashCode":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    .line 959
    .local v1, "bufferLength":I
    const/4 v2, 0x0

    .local v2, "pos":I
    :goto_5
    if-ge v2, v1, :cond_27b

    .line 960
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 961
    .local v3, "typeAndOffset":I
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v4

    .line 963
    .local v4, "entryNumber":I
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    .line 965
    .local v5, "offset":J
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v7

    packed-switch v7, :pswitch_data_29c

    goto/16 :goto_277

    .line 1165
    :pswitch_1c
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1166
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    .line 1167
    .local v7, "submessage":Ljava/lang/Object;
    mul-int/lit8 v8, v0, 0x35

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v9

    add-int/2addr v8, v9

    .line 1168
    .end local v0    # "hashCode":I
    .end local v7    # "submessage":Ljava/lang/Object;
    .local v8, "hashCode":I
    move v0, v8

    goto/16 :goto_277

    .line 1160
    .end local v8    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_30
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1161
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    goto/16 :goto_277

    .line 1155
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_44
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1156
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1150
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_54
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1151
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1145
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_68
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1146
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1140
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_78
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1141
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1135
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_88
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1136
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1130
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_98
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1131
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1124
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_ac
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1125
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    .line 1126
    .local v7, "submessage":Ljava/lang/Object;
    mul-int/lit8 v8, v0, 0x35

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v9

    add-int/2addr v8, v9

    .line 1127
    .end local v0    # "hashCode":I
    .end local v7    # "submessage":Ljava/lang/Object;
    .restart local v8    # "hashCode":I
    move v0, v8

    goto/16 :goto_277

    .line 1118
    .end local v8    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_c0
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1119
    mul-int/lit8 v7, v0, 0x35

    .line 1120
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    goto/16 :goto_277

    .line 1113
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_d6
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1114
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v8

    invoke-static {v8}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1108
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_ea
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1109
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1103
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_fa
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1104
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1098
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_10e
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1099
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1093
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_11e
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1094
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1088
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_132
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1089
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1083
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_146
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1084
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1076
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_15a
    invoke-direct {p0, p1, v4, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 1077
    mul-int/lit8 v7, v0, 0x35

    .line 1079
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    move v0, v7

    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    goto/16 :goto_277

    .line 1073
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_172
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1074
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1070
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_180
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1071
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1030
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_18e
    const/16 v7, 0x25

    .line 1031
    .local v7, "protoHash":I
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    .line 1032
    .local v8, "submessage":Ljava/lang/Object;
    if-eqz v8, :cond_19a

    .line 1033
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v7

    .line 1035
    :cond_19a
    mul-int/lit8 v9, v0, 0x35

    add-int/2addr v9, v7

    .line 1036
    .end local v0    # "hashCode":I
    .local v9, "hashCode":I
    move v0, v9

    goto/16 :goto_277

    .line 1025
    .end local v7    # "protoHash":I
    .end local v8    # "submessage":Ljava/lang/Object;
    .end local v9    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1a0
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1026
    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1022
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1ae
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1023
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1019
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1b8
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1020
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1016
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1c6
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1017
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1013
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1d0
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1014
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1010
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1da
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1011
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 1007
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1e4
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1008
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 998
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1f2
    const/16 v7, 0x25

    .line 999
    .local v7, "protoHash":I
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    .line 1000
    .restart local v8    # "submessage":Ljava/lang/Object;
    if-eqz v8, :cond_1fe

    .line 1001
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v7

    .line 1003
    :cond_1fe
    mul-int/lit8 v9, v0, 0x35

    add-int/2addr v9, v7

    .line 1004
    .end local v0    # "hashCode":I
    .restart local v9    # "hashCode":I
    move v0, v9

    goto/16 :goto_277

    .line 994
    .end local v7    # "protoHash":I
    .end local v8    # "submessage":Ljava/lang/Object;
    .end local v9    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_204
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 995
    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    move v0, v7

    goto/16 :goto_277

    .line 991
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_214
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v8

    invoke-static {v8}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v8

    add-int/2addr v7, v8

    .line 992
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 988
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_221
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 989
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 985
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_22a
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 986
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 982
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_237
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 983
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 979
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_240
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 980
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 976
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_24d
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 977
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 973
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_25a
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v8

    add-int/2addr v7, v8

    .line 974
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_277

    .line 967
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_267
    mul-int/lit8 v7, v0, 0x35

    .line 970
    invoke-static {p1, v5, v6}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v8

    .line 969
    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 971
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    .line 959
    .end local v3    # "typeAndOffset":I
    .end local v4    # "entryNumber":I
    .end local v5    # "offset":J
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :cond_277
    :goto_277
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_5

    .line 1176
    .end local v2    # "pos":I
    :cond_27b
    mul-int/lit8 v2, v0, 0x35

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v3, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    .line 1178
    .end local v0    # "hashCode":I
    .local v2, "hashCode":I
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_29a

    .line 1179
    mul-int/lit8 v0, v2, 0x35

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v3, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hashCode()I

    move-result v3

    add-int v2, v0, v3

    .line 1182
    :cond_29a
    return v2

    nop

    :pswitch_data_29c
    .packed-switch 0x0
        :pswitch_267
        :pswitch_25a
        :pswitch_24d
        :pswitch_240
        :pswitch_237
        :pswitch_22a
        :pswitch_221
        :pswitch_214
        :pswitch_204
        :pswitch_1f2
        :pswitch_1e4
        :pswitch_1da
        :pswitch_1d0
        :pswitch_1c6
        :pswitch_1b8
        :pswitch_1ae
        :pswitch_1a0
        :pswitch_18e
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_180
        :pswitch_172
        :pswitch_15a
        :pswitch_146
        :pswitch_132
        :pswitch_11e
        :pswitch_10e
        :pswitch_fa
        :pswitch_ea
        :pswitch_d6
        :pswitch_c0
        :pswitch_ac
        :pswitch_98
        :pswitch_88
        :pswitch_78
        :pswitch_68
        :pswitch_54
        :pswitch_44
        :pswitch_30
        :pswitch_1c
    .end packed-switch
.end method

.method public final blacklist isInitialized(Ljava/lang/Object;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 4483
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v2, 0xfffff

    .line 4484
    .local v2, "currentPresenceFieldOffset":I
    const/4 v3, 0x0

    .line 4485
    .local v3, "currentPresenceField":I
    const/4 v4, 0x0

    move v6, v4

    .local v6, "i":I
    :goto_a
    iget v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v5, 0x1

    const/4 v7, 0x0

    if-ge v6, v4, :cond_8f

    .line 4486
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v4, v4, v6

    .line 4487
    .local v4, "pos":I
    invoke-direct {v0, v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v8

    .line 4488
    .local v8, "number":I
    invoke-direct {v0, v4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v9

    .line 4490
    .local v9, "typeAndOffset":I
    iget-object v10, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v11, v4, 0x2

    aget v10, v10, v11

    .line 4491
    .local v10, "presenceMaskAndOffset":I
    const v11, 0xfffff

    and-int v12, v10, v11

    .line 4492
    .local v12, "presenceFieldOffset":I
    ushr-int/lit8 v13, v10, 0x14

    shl-int/2addr v5, v13

    .line 4493
    .local v5, "presenceMask":I
    if-eq v12, v2, :cond_40

    .line 4494
    move v2, v12

    .line 4495
    if-eq v2, v11, :cond_3b

    .line 4496
    sget-object v11, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v13, v12

    invoke-virtual {v11, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    move v15, v3

    move v3, v2

    move v2, v4

    move v4, v15

    goto :goto_44

    .line 4495
    :cond_3b
    move v15, v3

    move v3, v2

    move v2, v4

    move v4, v15

    goto :goto_44

    .line 4493
    :cond_40
    move v15, v3

    move v3, v2

    move v2, v4

    move v4, v15

    .line 4500
    .local v2, "pos":I
    .local v3, "currentPresenceFieldOffset":I
    .local v4, "currentPresenceField":I
    :goto_44
    invoke-static {v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isRequired(I)Z

    move-result v11

    if-eqz v11, :cond_51

    .line 4501
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v11

    if-nez v11, :cond_51

    .line 4503
    return v7

    .line 4510
    :cond_51
    invoke-static {v9}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v11

    sparse-switch v11, :sswitch_data_a2

    goto :goto_89

    .line 4527
    :sswitch_59
    invoke-direct {v0, v1, v8, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v11

    if-eqz v11, :cond_89

    .line 4528
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v11

    invoke-static {v1, v9, v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Schema;)Z

    move-result v11

    if-nez v11, :cond_89

    .line 4529
    return v7

    .line 4533
    :sswitch_6a
    invoke-direct {v0, v1, v9, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMapInitialized(Ljava/lang/Object;II)Z

    move-result v11

    if-nez v11, :cond_89

    .line 4534
    return v7

    .line 4521
    :sswitch_71
    invoke-direct {v0, v1, v9, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isListInitialized(Ljava/lang/Object;II)Z

    move-result v11

    if-nez v11, :cond_89

    .line 4522
    return v7

    .line 4513
    :sswitch_78
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v11

    if-eqz v11, :cond_89

    .line 4515
    invoke-direct {v0, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v11

    invoke-static {v1, v9, v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/Schema;)Z

    move-result v11

    if-nez v11, :cond_89

    .line 4516
    return v7

    .line 4485
    .end local v2    # "pos":I
    .end local v5    # "presenceMask":I
    .end local v8    # "number":I
    .end local v9    # "typeAndOffset":I
    .end local v10    # "presenceMaskAndOffset":I
    .end local v12    # "presenceFieldOffset":I
    :cond_89
    :goto_89
    add-int/lit8 v6, v6, 0x1

    move v2, v3

    move v3, v4

    goto/16 :goto_a

    .line 4542
    .end local v4    # "currentPresenceField":I
    .end local v6    # "i":I
    .local v2, "currentPresenceFieldOffset":I
    .local v3, "currentPresenceField":I
    :cond_8f
    iget-boolean v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v4, :cond_a0

    .line 4543
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v4, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result v4

    if-nez v4, :cond_a0

    .line 4544
    return v7

    .line 4548
    :cond_a0
    return v5

    nop

    :sswitch_data_a2
    .sparse-switch
        0x9 -> :sswitch_78
        0x11 -> :sswitch_78
        0x1b -> :sswitch_71
        0x31 -> :sswitch_71
        0x32 -> :sswitch_6a
        0x3c -> :sswitch_59
        0x44 -> :sswitch_59
    .end sparse-switch
.end method

.method public blacklist makeImmutable(Ljava/lang/Object;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 4308
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 4309
    return-void

    .line 4314
    :cond_7
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_17

    .line 4315
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 4316
    .local v0, "generatedMessage":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<**>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    .line 4317
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    .line 4318
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 4321
    .end local v0    # "generatedMessage":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<**>;"
    :cond_17
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    .line 4322
    .local v0, "bufferLength":I
    const/4 v1, 0x0

    .local v1, "pos":I
    :goto_1b
    if-ge v1, v0, :cond_75

    .line 4323
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    .line 4324
    .local v2, "typeAndOffset":I
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 4325
    .local v3, "offset":J
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v5

    packed-switch v5, :pswitch_data_84

    :pswitch_2c
    goto :goto_72

    .line 4334
    :pswitch_2d
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-direct {p0, p1, v5, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_72

    .line 4335
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v5

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    goto :goto_72

    .line 4374
    :pswitch_45
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 4375
    .local v5, "mapField":Ljava/lang/Object;
    if-eqz v5, :cond_72

    .line 4376
    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mapFieldSchema:Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    invoke-interface {v7, v5}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, p1, v3, v4, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_72

    .line 4370
    .end local v5    # "mapField":Ljava/lang/Object;
    :pswitch_59
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->listFieldSchema:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    invoke-interface {v5, p1, v3, v4}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;->makeImmutableListAt(Ljava/lang/Object;J)V

    .line 4371
    goto :goto_72

    .line 4328
    :pswitch_5f
    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v5

    if-eqz v5, :cond_72

    .line 4329
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v5

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 4322
    .end local v2    # "typeAndOffset":I
    .end local v3    # "offset":J
    :cond_72
    :goto_72
    add-int/lit8 v1, v1, 0x3

    goto :goto_1b

    .line 4382
    .end local v1    # "pos":I
    :cond_75
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4383
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_83

    .line 4384
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4386
    :cond_83
    return-void

    :pswitch_data_84
    .packed-switch 0x9
        :pswitch_5f
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_5f
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_59
        :pswitch_45
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2d
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2d
    .end packed-switch
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 10
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2953
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    if-eqz p3, :cond_11

    .line 2956
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 2957
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "reader":Landroid/net/http/internal/com/google/protobuf/Reader;
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .local v3, "message":Ljava/lang/Object;, "TT;"
    .local v4, "reader":Landroid/net/http/internal/com/google/protobuf/Reader;
    .local v5, "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeFromHelper(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 2958
    return-void

    .line 2954
    .end local v3    # "message":Ljava/lang/Object;, "TT;"
    .end local v4    # "reader":Landroid/net/http/internal/com/google/protobuf/Reader;
    .end local v5    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .restart local p1    # "message":Ljava/lang/Object;, "TT;"
    .restart local p2    # "reader":Landroid/net/http/internal/com/google/protobuf/Reader;
    .restart local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :cond_11
    move-object v3, p1

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .restart local v3    # "message":Ljava/lang/Object;, "TT;"
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    .line 1187
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 1188
    if-eqz p2, :cond_20

    .line 1191
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    if-ge v0, v1, :cond_11

    .line 1193
    invoke-direct {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1191
    add-int/lit8 v0, v0, 0x3

    goto :goto_6

    .line 1196
    .end local v0    # "i":I
    :cond_11
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->mergeUnknownFields(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1198
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_1f

    .line 1199
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->extensionSchema:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->mergeExtensions(Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1201
    :cond_1f
    return-void

    .line 1189
    :cond_20
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)V
    .registers 13
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4303
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "data":[B
    .end local p3    # "position":I
    .end local p4    # "limit":I
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v1, "message":Ljava/lang/Object;, "TT;"
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v6, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-virtual/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    .line 4304
    return-void
.end method

.method public blacklist newInstance()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 799
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newInstanceSchema:Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;->newInstance(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method blacklist parseMessage(Ljava/lang/Object;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 38
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "endDelimited"    # I
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3938
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3939
    sget-object v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3940
    .local v9, "unsafe":Lsun/misc/Unsafe;
    const v3, 0xfffff

    .line 3941
    .local v3, "currentPresenceFieldOffset":I
    const/4 v5, 0x0

    .line 3942
    .local v5, "currentPresenceField":I
    const/4 v6, 0x0

    .line 3943
    .local v6, "tag":I
    const/4 v8, -0x1

    .line 3944
    .local v8, "oldNumber":I
    const/4 v10, 0x0

    move v11, v10

    move v10, v5

    move v5, v8

    move v8, v3

    move/from16 v3, p3

    .line 3945
    .end local p3    # "position":I
    .local v3, "position":I
    .local v5, "oldNumber":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "currentPresenceField":I
    .local v11, "pos":I
    :goto_1c
    if-ge v3, v4, :cond_647

    .line 3946
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "position":I
    .local v13, "position":I
    aget-byte v3, v2, v3

    .line 3947
    .end local v6    # "tag":I
    .local v3, "tag":I
    if-gez v3, :cond_30

    .line 3948
    invoke-static {v3, v2, v13, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 3949
    iget v3, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    move/from16 v28, v13

    move v13, v3

    move/from16 v3, v28

    goto :goto_35

    .line 3947
    :cond_30
    move/from16 v28, v13

    move v13, v3

    move/from16 v3, v28

    .line 3951
    .local v3, "position":I
    .local v13, "tag":I
    :goto_35
    ushr-int/lit8 v14, v13, 0x3

    .line 3952
    .local v14, "number":I
    and-int/lit8 v6, v13, 0x7

    .line 3953
    .local v6, "wireType":I
    if-le v14, v5, :cond_46

    .line 3954
    const p3, 0xfffff

    div-int/lit8 v12, v11, 0x3

    invoke-direct {v0, v14, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->positionForFieldNumber(II)I

    move-result v11

    move v12, v11

    goto :goto_4e

    .line 3956
    :cond_46
    const p3, 0xfffff

    invoke-direct {v0, v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v11

    move v12, v11

    .line 3958
    .end local v11    # "pos":I
    .local v12, "pos":I
    :goto_4e
    move/from16 v16, v14

    .line 3959
    .end local v5    # "oldNumber":I
    .local v16, "oldNumber":I
    const/4 v5, -0x1

    if-ne v12, v5, :cond_60

    .line 3961
    const/4 v5, 0x0

    move v2, v3

    move v12, v5

    move v11, v6

    move-object/from16 v25, v9

    move/from16 v24, v10

    move v5, v13

    move v10, v14

    move-object v9, v0

    .end local v12    # "pos":I
    .local v5, "pos":I
    goto/16 :goto_5ec

    .line 3963
    .end local v5    # "pos":I
    .restart local v12    # "pos":I
    :cond_60
    iget-object v5, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v11, v12, 0x1

    aget v11, v5, v11

    .line 3964
    .local v11, "typeAndOffset":I
    invoke-static {v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->type(I)I

    move-result v5

    .line 3965
    .local v5, "fieldType":I
    invoke-static {v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v17

    .line 3966
    .local v17, "fieldOffset":J
    const/16 v2, 0x11

    move/from16 v19, v3

    .end local v3    # "position":I
    .local v19, "position":I
    if-gt v5, v2, :cond_4a3

    .line 3968
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v20, v12, 0x2

    aget v20, v2, v20

    .line 3969
    .local v20, "presenceMaskAndOffset":I
    ushr-int/lit8 v2, v20, 0x14

    const/4 v3, 0x1

    shl-int v22, v3, v2

    .line 3970
    .local v22, "presenceMask":I
    and-int v2, v20, p3

    .line 3973
    .local v2, "presenceFieldOffset":I
    const/16 v23, 0x0

    if-eq v2, v8, :cond_a3

    .line 3974
    move/from16 v3, p3

    if-eq v8, v3, :cond_8d

    .line 3975
    int-to-long v3, v8

    invoke-virtual {v9, v1, v3, v4, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3977
    :cond_8d
    move v3, v2

    .line 3981
    .end local v8    # "currentPresenceFieldOffset":I
    .local v3, "currentPresenceFieldOffset":I
    const v4, 0xfffff

    if-ne v2, v4, :cond_98

    .line 3982
    move/from16 p3, v5

    move/from16 v4, v23

    goto :goto_9f

    .line 3983
    :cond_98
    move/from16 p3, v5

    .end local v5    # "fieldType":I
    .local p3, "fieldType":I
    int-to-long v4, v2

    invoke-virtual {v9, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :goto_9f
    move v10, v3

    move/from16 v24, v4

    .end local v10    # "currentPresenceField":I
    .local v4, "currentPresenceField":I
    goto :goto_a8

    .line 3973
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .end local p3    # "fieldType":I
    .restart local v5    # "fieldType":I
    .restart local v8    # "currentPresenceFieldOffset":I
    .restart local v10    # "currentPresenceField":I
    :cond_a3
    move/from16 p3, v5

    .end local v5    # "fieldType":I
    .restart local p3    # "fieldType":I
    move/from16 v24, v10

    move v10, v8

    .line 3985
    .end local v8    # "currentPresenceFieldOffset":I
    .local v10, "currentPresenceFieldOffset":I
    .local v24, "currentPresenceField":I
    :goto_a8
    const/4 v3, 0x5

    packed-switch p3, :pswitch_data_6a8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v1, "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .local v15, "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local v25, "number":I
    .local p3, "currentPresenceFieldOffset":I
    goto/16 :goto_497

    .line 4116
    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_c2
    const/4 v3, 0x3

    if-ne v6, v3, :cond_104

    .line 4117
    move v3, v2

    .end local v2    # "presenceFieldOffset":I
    .local v3, "presenceFieldOffset":I
    invoke-direct {v0, v1, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    .line 4118
    .local v2, "current":Ljava/lang/Object;
    shl-int/lit8 v4, v14, 0x3

    or-int/lit8 v4, v4, 0x4

    .line 4119
    .local v4, "endTag":I
    nop

    .line 4122
    move v5, v3

    .end local v3    # "presenceFieldOffset":I
    .local v5, "presenceFieldOffset":I
    invoke-direct {v0, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 4120
    move v8, v10

    move/from16 v10, p3

    move/from16 p3, v8

    move/from16 v8, v19

    move/from16 v19, v5

    move v5, v8

    move-object v8, v7

    move-object/from16 v25, v9

    move v7, v4

    move v9, v6

    move-object/from16 v4, p2

    move/from16 v6, p4

    .end local v4    # "endTag":I
    .end local v6    # "wireType":I
    .local v5, "position":I
    .local v7, "endTag":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4128
    move/from16 v28, v7

    move-object v7, v4

    move/from16 v4, v28

    .end local v5    # "position":I
    .end local v7    # "endTag":I
    .local v3, "position":I
    .restart local v4    # "endTag":I
    invoke-direct {v0, v1, v12, v2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 4129
    or-int v5, v24, v22

    .line 4130
    .end local v24    # "currentPresenceField":I
    .local v5, "currentPresenceField":I
    move/from16 v4, p4

    move v10, v5

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move-object/from16 v9, v25

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4116
    .end local v3    # "position":I
    .end local v4    # "endTag":I
    .end local v5    # "currentPresenceField":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .local v19, "position":I
    .restart local v24    # "currentPresenceField":I
    .local p3, "fieldType":I
    :cond_104
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-object/from16 v25, v9

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .restart local v3    # "position":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    move-object v2, v8

    move-object v8, v7

    move-object v7, v2

    move-object/from16 v2, v25

    move/from16 v25, v14

    move-object v14, v2

    move v15, v11

    move-object v11, v1

    move-wide/from16 v1, v17

    move/from16 v17, v10

    move v10, v3

    goto/16 :goto_497

    .line 4106
    .end local v3    # "position":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_124
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-object/from16 v25, v9

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .restart local v3    # "position":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_15d

    .line 4107
    invoke-static {v7, v3, v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v21

    .line 4108
    .end local v3    # "position":I
    .local v21, "position":I
    iget-wide v2, v8, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 4109
    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    .line 4108
    move-object v2, v1

    move-wide/from16 v3, v17

    move-object/from16 v1, v25

    .end local v17    # "fieldOffset":J
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v1, "unsafe":Lsun/misc/Unsafe;
    .local v3, "fieldOffset":J
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 4111
    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move-wide v4, v3

    .end local v1    # "unsafe":Lsun/misc/Unsafe;
    .end local v3    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .local v4, "fieldOffset":J
    or-int v3, v24, v22

    .line 4112
    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v3

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v21

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4106
    .end local v2    # "unsafe":Lsun/misc/Unsafe;
    .end local v4    # "fieldOffset":J
    .end local v21    # "position":I
    .local v3, "position":I
    .restart local v17    # "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    :cond_15d
    move-wide/from16 v4, v17

    move-object/from16 v2, v25

    .end local v17    # "fieldOffset":J
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v2    # "unsafe":Lsun/misc/Unsafe;
    .restart local v4    # "fieldOffset":J
    move-object v15, v8

    move-object v8, v7

    move-object v7, v15

    move/from16 v17, v10

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v2

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_497

    .line 4097
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_16f
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_19e

    .line 4098
    invoke-static {v7, v3, v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4099
    iget v6, v8, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4100
    invoke-static {v6}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    .line 4099
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4101
    or-int v6, v24, v22

    .line 4102
    .end local v24    # "currentPresenceField":I
    .local v6, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v6

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4097
    .end local v6    # "currentPresenceField":I
    .restart local v24    # "currentPresenceField":I
    :cond_19e
    move-object v15, v8

    move-object v8, v7

    move-object v7, v15

    move/from16 v17, v10

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v2

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_497

    .line 4078
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_1ac
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_217

    .line 4079
    invoke-static {v7, v3, v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4080
    iget v6, v8, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4081
    .local v6, "enumValue":I
    move/from16 v17, v3

    .end local v3    # "position":I
    .local v17, "position":I
    invoke-direct {v0, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 4082
    .local v3, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    invoke-static {v11}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isLegacyEnumIsClosed(I)Z

    move-result v18

    if-eqz v18, :cond_1fe

    if-eqz v3, :cond_1fe

    .line 4084
    invoke-interface {v3, v6}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v18

    if-eqz v18, :cond_1dd

    move-object/from16 v18, v3

    move/from16 v25, v14

    goto :goto_202

    .line 4091
    :cond_1dd
    move-object/from16 v18, v3

    .end local v3    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .local v18, "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v3

    move/from16 v25, v14

    .end local v14    # "number":I
    .local v25, "number":I
    int-to-long v14, v6

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v3, v13, v14}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 4093
    move/from16 v4, p4

    move-object v9, v2

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v17

    move/from16 v10, v24

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4082
    .end local v18    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .end local v25    # "number":I
    .restart local v3    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .restart local v14    # "number":I
    :cond_1fe
    move-object/from16 v18, v3

    move/from16 v25, v14

    .line 4086
    .end local v3    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .end local v14    # "number":I
    .restart local v18    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .restart local v25    # "number":I
    :goto_202
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4087
    or-int v3, v24, v22

    move/from16 v4, p4

    move-object v9, v2

    move v10, v3

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v17

    move/from16 v8, p3

    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    goto/16 :goto_1c

    .line 4078
    .end local v6    # "enumValue":I
    .end local v17    # "position":I
    .end local v18    # "enumVerifier":Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .end local v25    # "number":I
    .local v3, "position":I
    .restart local v14    # "number":I
    .restart local v24    # "currentPresenceField":I
    :cond_217
    move/from16 v25, v14

    .end local v14    # "number":I
    .restart local v25    # "number":I
    move-object v14, v8

    move-object v8, v7

    move-object v7, v14

    move-object v14, v2

    move/from16 v17, v10

    move v15, v11

    move-object v11, v1

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_497

    .line 4070
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v14    # "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_225
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move/from16 v25, v14

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v14    # "number":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_253

    .line 4071
    invoke-static {v7, v3, v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBytes([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4072
    iget-object v6, v8, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4073
    or-int v6, v24, v22

    .line 4074
    .end local v24    # "currentPresenceField":I
    .local v6, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v6

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4070
    .end local v6    # "currentPresenceField":I
    .restart local v24    # "currentPresenceField":I
    :cond_253
    move-object v14, v8

    move-object v8, v7

    move-object v7, v14

    move-object v14, v2

    move/from16 v17, v10

    move v15, v11

    move-object v11, v1

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_497

    .line 4059
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v14    # "number":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_25f
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move/from16 v25, v14

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v14    # "number":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_2a6

    .line 4060
    move-object v6, v1

    invoke-direct {v0, v6, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    .line 4061
    .local v1, "current":Ljava/lang/Object;
    nop

    .line 4063
    move-object v14, v2

    .end local v2    # "unsafe":Lsun/misc/Unsafe;
    .local v14, "unsafe":Lsun/misc/Unsafe;
    invoke-direct {v0, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v2

    .line 4062
    move/from16 v17, v10

    move v15, v11

    move-wide v10, v4

    move/from16 v5, p4

    move v4, v3

    move-object v3, v7

    move-object v7, v6

    move-object v6, v8

    .end local v3    # "position":I
    .end local v11    # "typeAndOffset":I
    .local v4, "position":I
    .local v10, "fieldOffset":J
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4064
    move-object v8, v3

    move-object v3, v1

    move-object v1, v6

    .end local v1    # "current":Ljava/lang/Object;
    .end local v4    # "position":I
    .local v2, "position":I
    .local v3, "current":Ljava/lang/Object;
    invoke-direct {v0, v7, v12, v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 4065
    or-int v4, v24, v22

    .line 4066
    .end local v24    # "currentPresenceField":I
    .local v4, "currentPresenceField":I
    move-object v3, v7

    move-object v7, v1

    move-object v1, v3

    move v3, v2

    move v10, v4

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    move/from16 v4, p4

    goto/16 :goto_1c

    .line 4059
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .end local v15    # "typeAndOffset":I
    .end local v17    # "fieldType":I
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .local v3, "position":I
    .local v4, "fieldOffset":J
    .local v10, "fieldType":I
    .restart local v11    # "typeAndOffset":I
    .restart local v24    # "currentPresenceField":I
    :cond_2a6
    move-object v14, v7

    move-object v7, v1

    move-object v1, v8

    move-object v8, v14

    move-object v14, v2

    move v2, v3

    move/from16 v17, v10

    move v15, v11

    move-wide v10, v4

    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v10, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .restart local v17    # "fieldType":I
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_497

    .line 4047
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_2bc
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_2fe

    .line 4048
    invoke-static {v15}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v3

    if-eqz v3, :cond_2e2

    .line 4049
    invoke-static {v8, v2, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v3, v2

    goto :goto_2e7

    .line 4051
    :cond_2e2
    invoke-static {v8, v2, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeString([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v3, v2

    .line 4053
    .end local v2    # "position":I
    .restart local v3    # "position":I
    :goto_2e7
    iget-object v2, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v14, v7, v10, v11, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4054
    or-int v2, v24, v22

    .line 4055
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4047
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_2fe
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_497

    .line 4039
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_30a
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_348

    .line 4040
    invoke-static {v8, v2, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4041
    .end local v2    # "position":I
    .restart local v3    # "position":I
    iget-wide v4, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v26, 0x0

    cmp-long v2, v4, v26

    if-eqz v2, :cond_331

    const/4 v2, 0x1

    goto :goto_333

    :cond_331
    move/from16 v2, v23

    :goto_333
    invoke-static {v7, v10, v11, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 4042
    or-int v2, v24, v22

    .line 4043
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4039
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_348
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_497

    .line 4031
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_354
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-ne v9, v3, :cond_388

    .line 4032
    invoke-static {v8, v2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-virtual {v14, v7, v10, v11, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4033
    add-int/lit8 v3, v2, 0x4

    .line 4034
    .end local v2    # "position":I
    .restart local v3    # "position":I
    or-int v2, v24, v22

    .line 4035
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4031
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_388
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_497

    .line 4022
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_394
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v3, 0x1

    if-ne v9, v3, :cond_3cc

    .line 4023
    invoke-static {v8, v2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    move-wide v3, v10

    move v10, v2

    move-object v2, v7

    move-object v7, v1

    move-object v1, v14

    .end local v2    # "position":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v1, "unsafe":Lsun/misc/Unsafe;
    .local v3, "fieldOffset":J
    .local v10, "position":I
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 4024
    move-object v1, v2

    .end local v1    # "unsafe":Lsun/misc/Unsafe;
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    add-int/lit8 v2, v10, 0x8

    .line 4025
    .end local v10    # "position":I
    .restart local v2    # "position":I
    or-int v10, v24, v22

    .line 4026
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move v3, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4022
    .end local v3    # "fieldOffset":J
    .local v10, "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    :cond_3cc
    move-object v3, v7

    move-object v7, v1

    move-object v1, v3

    move-wide v3, v10

    move v10, v2

    .end local v2    # "position":I
    .restart local v3    # "fieldOffset":J
    .local v10, "position":I
    move-object v11, v1

    move-wide v1, v3

    goto/16 :goto_497

    .line 4013
    .end local v3    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_3d5
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-wide/from16 v3, v17

    move/from16 v17, p3

    move-object v14, v9

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v3    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_400

    .line 4014
    invoke-static {v8, v10, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4015
    .end local v10    # "position":I
    .local v2, "position":I
    iget v5, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v14, v1, v3, v4, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4016
    or-int v10, v24, v22

    .line 4017
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move v3, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4013
    .end local v2    # "position":I
    .local v10, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_400
    move-object v11, v1

    move-wide v1, v3

    goto/16 :goto_497

    .line 4004
    .end local v3    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_404
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-wide/from16 v3, v17

    move/from16 v17, p3

    move-object v14, v9

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v3    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_436

    .line 4005
    invoke-static {v8, v10, v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v10

    .line 4006
    iget-wide v5, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    move-object v2, v1

    move-object v1, v14

    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v1    # "unsafe":Lsun/misc/Unsafe;
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 4007
    move-object v11, v2

    move-wide v1, v3

    .end local v3    # "fieldOffset":J
    .local v1, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    or-int v3, v24, v22

    .line 4008
    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    move v1, v10

    move v10, v3

    move v3, v1

    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4004
    .end local v1    # "fieldOffset":J
    .local v3, "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    :cond_436
    move-object v11, v1

    move-wide v1, v3

    .end local v3    # "fieldOffset":J
    .restart local v1    # "fieldOffset":J
    goto/16 :goto_497

    .line 3995
    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_43a
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-ne v9, v3, :cond_497

    .line 3996
    invoke-static {v8, v10}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v3

    invoke-static {v11, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 3997
    add-int/lit8 v3, v10, 0x4

    .line 3998
    .end local v10    # "position":I
    .local v3, "position":I
    or-int v10, v24, v22

    .line 3999
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 3987
    .end local v1    # "fieldOffset":J
    .end local v3    # "position":I
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .restart local v24    # "currentPresenceField":I
    .local p3, "fieldType":I
    :pswitch_468
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v3, 0x1

    if-ne v9, v3, :cond_497

    .line 3988
    invoke-static {v8, v10}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v3

    invoke-static {v11, v1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 3989
    add-int/lit8 v3, v10, 0x8

    .line 3990
    .end local v10    # "position":I
    .restart local v3    # "position":I
    or-int v10, v24, v22

    .line 3991
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_1c

    .line 4136
    .end local v3    # "position":I
    .end local v19    # "presenceFieldOffset":I
    .end local v20    # "presenceMaskAndOffset":I
    .end local v22    # "presenceMask":I
    .local v10, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_497
    :goto_497
    move/from16 v8, p3

    move v11, v9

    move v2, v10

    move v5, v13

    move/from16 v10, v25

    move-object v9, v0

    move-object/from16 v25, v14

    goto/16 :goto_5ec

    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v24    # "currentPresenceField":I
    .end local v25    # "number":I
    .end local p3    # "currentPresenceFieldOffset":I
    .local v5, "fieldType":I
    .restart local v6    # "wireType":I
    .restart local v8    # "currentPresenceFieldOffset":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceField":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    :cond_4a3
    move/from16 v24, v10

    move v15, v11

    move/from16 v25, v14

    move/from16 v10, v19

    move-object v11, v1

    move-object v14, v9

    move-wide/from16 v1, v17

    move/from16 v17, v5

    move v9, v6

    .end local v5    # "fieldType":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .end local v19    # "position":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "number":I
    const/16 v3, 0x1b

    move/from16 v4, v17

    .end local v17    # "fieldType":I
    .local v4, "fieldType":I
    if-ne v4, v3, :cond_518

    .line 4138
    const/4 v6, 0x2

    if-ne v9, v6, :cond_509

    .line 4139
    invoke-virtual {v14, v11, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 4140
    .local v3, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    invoke-interface {v3}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v5

    if-nez v5, :cond_4db

    .line 4141
    invoke-interface {v3}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->size()I

    move-result v5

    .line 4142
    .local v5, "size":I
    nop

    .line 4144
    if-nez v5, :cond_4d0

    const/16 v6, 0xa

    goto :goto_4d2

    :cond_4d0
    mul-int/lit8 v6, v5, 0x2

    .line 4143
    :goto_4d2
    invoke-interface {v3, v6}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 4145
    invoke-virtual {v14, v11, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v6, v3

    goto :goto_4dc

    .line 4140
    .end local v5    # "size":I
    :cond_4db
    move-object v6, v3

    .line 4147
    .end local v3    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    :goto_4dc
    nop

    .line 4149
    move-wide v2, v1

    .end local v1    # "fieldOffset":J
    .local v2, "fieldOffset":J
    invoke-direct {v0, v12}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 4148
    move v5, v10

    move v10, v4

    move v4, v5

    move/from16 v5, p4

    move/from16 v17, v8

    move v8, v12

    move-wide/from16 v28, v2

    move-object/from16 v3, p2

    move v2, v13

    move-wide/from16 v12, v28

    .end local v13    # "tag":I
    .local v2, "tag":I
    .local v4, "position":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .local v17, "currentPresenceFieldOffset":I
    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageList(Landroid/net/http/internal/com/google/protobuf/Schema;I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 4150
    move v5, v2

    .end local v2    # "tag":I
    .end local v4    # "position":I
    .local v1, "position":I
    .local v5, "tag":I
    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v3, v1

    move v6, v5

    move-object v1, v11

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v10, v24

    move v11, v8

    move/from16 v8, v17

    goto/16 :goto_1c

    .line 4138
    .end local v5    # "tag":I
    .end local v6    # "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    .end local v17    # "currentPresenceFieldOffset":I
    .local v1, "fieldOffset":J
    .local v4, "fieldType":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "position":I
    .local v12, "pos":I
    .restart local v13    # "tag":I
    :cond_509
    move/from16 v17, v8

    move v3, v10

    move v8, v12

    move v5, v13

    move-wide v12, v1

    move v10, v4

    .end local v1    # "fieldOffset":J
    .end local v4    # "fieldType":I
    .end local v13    # "tag":I
    .local v3, "position":I
    .restart local v5    # "tag":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v17    # "currentPresenceFieldOffset":I
    move v11, v9

    move/from16 v10, v25

    move v9, v5

    move-object/from16 v25, v14

    goto/16 :goto_5a9

    .line 4152
    .end local v3    # "position":I
    .end local v5    # "tag":I
    .end local v17    # "currentPresenceFieldOffset":I
    .restart local v1    # "fieldOffset":J
    .restart local v4    # "fieldType":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "position":I
    .local v12, "pos":I
    .restart local v13    # "tag":I
    :cond_518
    move/from16 v17, v8

    move v3, v10

    move v8, v12

    move v5, v13

    move-wide v12, v1

    move v10, v4

    .end local v1    # "fieldOffset":J
    .end local v4    # "fieldType":I
    .end local v13    # "tag":I
    .restart local v3    # "position":I
    .restart local v5    # "tag":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v17    # "currentPresenceFieldOffset":I
    const/16 v1, 0x31

    if-gt v10, v1, :cond_562

    .line 4154
    move v1, v3

    .line 4155
    .local v1, "oldPosition":I
    move v7, v9

    move v4, v10

    .end local v9    # "wireType":I
    .end local v10    # "fieldType":I
    .restart local v4    # "fieldType":I
    .local v7, "wireType":I
    int-to-long v9, v15

    .line 4156
    move-object/from16 v2, p2

    move/from16 v18, v15

    move/from16 v6, v25

    move v15, v1

    move-object v1, v11

    move-object/from16 v25, v14

    move-object/from16 v14, p6

    move v11, v4

    move/from16 v4, p4

    .end local v1    # "oldPosition":I
    .end local v4    # "fieldType":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v6, "number":I
    .local v11, "fieldType":I
    .local v15, "oldPosition":I
    .local v18, "typeAndOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    invoke-direct/range {v0 .. v14}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4169
    move v9, v5

    move v10, v6

    move-wide v1, v12

    move v12, v11

    move v11, v7

    .end local v5    # "tag":I
    .end local v6    # "number":I
    .end local v7    # "wireType":I
    .local v1, "fieldOffset":J
    .local v9, "tag":I
    .local v10, "number":I
    .local v11, "wireType":I
    .local v12, "fieldType":I
    if-eq v3, v15, :cond_557

    .line 4170
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v11, v8

    move v6, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_1c

    .line 4172
    .end local v15    # "oldPosition":I
    :cond_557
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    goto/16 :goto_5ec

    .end local v1    # "fieldOffset":J
    .end local v11    # "wireType":I
    .end local v18    # "typeAndOffset":I
    .restart local v5    # "tag":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v15, "typeAndOffset":I
    .local v25, "number":I
    :cond_562
    move v11, v9

    move-wide v1, v12

    move/from16 v18, v15

    move v9, v5

    move v12, v10

    move/from16 v10, v25

    move-object/from16 v25, v14

    .end local v5    # "tag":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .end local v15    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "tag":I
    .local v10, "number":I
    .restart local v11    # "wireType":I
    .local v12, "fieldType":I
    .restart local v18    # "typeAndOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    const/16 v0, 0x32

    if-ne v12, v0, :cond_5b3

    .line 4173
    const/4 v6, 0x2

    if-ne v11, v6, :cond_5a9

    .line 4174
    move v13, v3

    .line 4175
    .local v13, "oldPosition":I
    move-object/from16 v0, p0

    move/from16 v4, p4

    move-wide v6, v1

    move v5, v8

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v8, p6

    .end local v1    # "fieldOffset":J
    .end local v8    # "pos":I
    .local v5, "pos":I
    .local v6, "fieldOffset":J
    invoke-direct/range {v0 .. v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->parseMapField(Ljava/lang/Object;[BIIIJLandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4176
    move v8, v5

    move-wide v1, v6

    .end local v5    # "pos":I
    .end local v6    # "fieldOffset":J
    .restart local v1    # "fieldOffset":J
    .restart local v8    # "pos":I
    if-eq v3, v13, :cond_59e

    .line 4177
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v11, v8

    move v6, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_1c

    .line 4179
    .end local v13    # "oldPosition":I
    :cond_59e
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    goto/16 :goto_5ec

    .line 4201
    .end local v1    # "fieldOffset":J
    .end local v10    # "number":I
    .end local v11    # "wireType":I
    .end local v12    # "fieldType":I
    .end local v18    # "typeAndOffset":I
    .local v5, "tag":I
    .local v9, "wireType":I
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v25, "number":I
    :cond_5a9
    :goto_5a9
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    .end local v5    # "tag":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v9, "tag":I
    .restart local v10    # "number":I
    .restart local v11    # "wireType":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    goto :goto_5ec

    .line 4181
    .restart local v1    # "fieldOffset":J
    .restart local v12    # "fieldType":I
    .restart local v18    # "typeAndOffset":I
    :cond_5b3
    move v14, v3

    .line 4182
    .local v14, "oldPosition":I
    nop

    .line 4183
    move-object/from16 v0, p0

    move/from16 v4, p4

    move-object/from16 v13, p6

    move v5, v9

    move v6, v10

    move v7, v11

    move v9, v12

    move-wide v10, v1

    move v12, v8

    move/from16 v8, v18

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .end local v1    # "fieldOffset":J
    .end local v11    # "wireType":I
    .end local v18    # "typeAndOffset":I
    .restart local v5    # "tag":I
    .local v6, "number":I
    .restart local v7    # "wireType":I
    .local v8, "typeAndOffset":I
    .local v9, "fieldType":I
    .local v10, "fieldOffset":J
    .local v12, "pos":I
    invoke-direct/range {v0 .. v13}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->parseOneofField(Ljava/lang/Object;[BIIIIIIIJILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4196
    move v15, v8

    move v4, v9

    move-wide v1, v10

    move v8, v12

    move-object v9, v0

    move v10, v6

    move v11, v7

    move-object v7, v13

    .end local v6    # "number":I
    .end local v7    # "wireType":I
    .end local v9    # "fieldType":I
    .end local v12    # "pos":I
    .restart local v1    # "fieldOffset":J
    .restart local v4    # "fieldType":I
    .local v8, "pos":I
    .local v10, "number":I
    .restart local v11    # "wireType":I
    .restart local v15    # "typeAndOffset":I
    if-eq v3, v14, :cond_5e8

    .line 4197
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v6, v5

    move v11, v8

    move-object v0, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_1c

    .line 4196
    :cond_5e8
    move v2, v3

    move v12, v8

    move/from16 v8, v17

    .line 4201
    .end local v1    # "fieldOffset":J
    .end local v3    # "position":I
    .end local v4    # "fieldType":I
    .end local v14    # "oldPosition":I
    .end local v15    # "typeAndOffset":I
    .end local v17    # "currentPresenceFieldOffset":I
    .local v2, "position":I
    .local v8, "currentPresenceFieldOffset":I
    .restart local v12    # "pos":I
    :goto_5ec
    move/from16 v15, p5

    if-ne v5, v15, :cond_5fd

    if-eqz v15, :cond_5fd

    .line 4202
    move-object/from16 v7, p1

    move/from16 v13, p4

    move v6, v2

    move v10, v8

    move v8, v5

    move/from16 v11, v24

    goto/16 :goto_65b

    .line 4205
    :cond_5fd
    iget-boolean v0, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_621

    iget-object v0, v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 4206
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    if-eq v0, v1, :cond_61e

    .line 4207
    move v0, v5

    .end local v5    # "tag":I
    .local v0, "tag":I
    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    iget-object v6, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move/from16 v3, p4

    invoke-static/range {v0 .. v7}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v7, v4

    move/from16 v13, p4

    move v5, v0

    move v3, v2

    .end local v0    # "tag":I
    .restart local v5    # "tag":I
    goto :goto_636

    .line 4206
    :cond_61e
    move-object/from16 v7, p1

    goto :goto_623

    .line 4205
    :cond_621
    move-object/from16 v7, p1

    .line 4212
    :goto_623
    nop

    .line 4213
    invoke-static {v7}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    .line 4212
    move-object/from16 v1, p2

    move/from16 v3, p4

    move v0, v5

    move-object/from16 v5, p6

    .end local v5    # "tag":I
    .restart local v0    # "tag":I
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILandroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v13, v3

    move v5, v0

    move v3, v2

    .line 4215
    .end local v0    # "tag":I
    .end local v2    # "position":I
    .end local v10    # "number":I
    .end local v11    # "wireType":I
    .restart local v3    # "position":I
    .restart local v5    # "tag":I
    :goto_636
    move-object/from16 v2, p2

    move v6, v5

    move-object v1, v7

    move-object v0, v9

    move v11, v12

    move v4, v13

    move/from16 v5, v16

    move/from16 v10, v24

    move-object/from16 v9, v25

    move-object/from16 v7, p6

    goto/16 :goto_1c

    .line 3945
    .end local v12    # "pos":I
    .end local v16    # "oldNumber":I
    .end local v24    # "currentPresenceField":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v5, "oldNumber":I
    .local v6, "tag":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceField":I
    .local v11, "pos":I
    :cond_647
    move/from16 v15, p5

    move-object v7, v1

    move v13, v4

    move/from16 v17, v8

    move-object/from16 v25, v9

    move/from16 v24, v10

    move-object v9, v0

    .end local v8    # "currentPresenceFieldOffset":I
    .end local v9    # "unsafe":Lsun/misc/Unsafe;
    .end local v10    # "currentPresenceField":I
    .restart local v17    # "currentPresenceFieldOffset":I
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    move/from16 v16, v5

    move v8, v6

    move v12, v11

    move/from16 v10, v17

    move v6, v3

    move/from16 v11, v24

    .line 4216
    .end local v3    # "position":I
    .end local v5    # "oldNumber":I
    .end local v17    # "currentPresenceFieldOffset":I
    .end local v24    # "currentPresenceField":I
    .local v6, "position":I
    .local v8, "tag":I
    .local v10, "currentPresenceFieldOffset":I
    .local v11, "currentPresenceField":I
    .restart local v12    # "pos":I
    .restart local v16    # "oldNumber":I
    :goto_65b
    const v3, 0xfffff

    if-eq v10, v3, :cond_667

    .line 4217
    int-to-long v0, v10

    move-object/from16 v14, v25

    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v14, "unsafe":Lsun/misc/Unsafe;
    invoke-virtual {v14, v7, v0, v1, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_669

    .line 4216
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    :cond_667
    move-object/from16 v14, v25

    .line 4219
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    :goto_669
    const/4 v0, 0x0

    .line 4220
    .local v0, "unknownFields":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    iget v1, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v3, v0

    move v0, v1

    .local v0, "i":I
    .local v3, "unknownFields":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    :goto_66e
    iget v1, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v0, v1, :cond_689

    .line 4221
    iget-object v1, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->intArray:[I

    aget v2, v1, v0

    iget-object v4, v9, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    .line 4222
    move-object/from16 v5, p1

    move-object v1, v7

    move v7, v0

    move-object v0, v9

    .end local v0    # "i":I
    .local v7, "i":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 4220
    add-int/lit8 v2, v7, 0x1

    move-object v7, v1

    move v0, v2

    .end local v7    # "i":I
    .local v2, "i":I
    goto :goto_66e

    .end local v2    # "i":I
    .restart local v0    # "i":I
    :cond_689
    move-object v1, v7

    move v7, v0

    move-object v0, v9

    .line 4229
    .end local v0    # "i":I
    if-eqz v3, :cond_693

    .line 4230
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->unknownFieldSchema:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    .line 4231
    invoke-virtual {v2, v1, v3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4233
    :cond_693
    if-nez v15, :cond_69d

    .line 4234
    if-ne v6, v13, :cond_698

    goto :goto_6a1

    .line 4235
    :cond_698
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 4238
    :cond_69d
    if-gt v6, v13, :cond_6a2

    if-ne v8, v15, :cond_6a2

    .line 4242
    :goto_6a1
    return v6

    .line 4239
    :cond_6a2
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    nop

    :pswitch_data_6a8
    .packed-switch 0x0
        :pswitch_468
        :pswitch_43a
        :pswitch_404
        :pswitch_404
        :pswitch_3d5
        :pswitch_394
        :pswitch_354
        :pswitch_30a
        :pswitch_2bc
        :pswitch_25f
        :pswitch_225
        :pswitch_3d5
        :pswitch_1ac
        :pswitch_354
        :pswitch_394
        :pswitch_16f
        :pswitch_124
        :pswitch_c2
    .end packed-switch
.end method

.method public blacklist writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 5
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2072
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->DESCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_c

    .line 2073
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeFieldsInDescendingOrder(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    goto :goto_f

    .line 2075
    :cond_c
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->writeFieldsInAscendingOrder(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 2077
    :goto_f
    return-void
.end method
