.class abstract Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "SchemaUtil.java"


# static fields
.field private static final GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

.field private static final UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

.field private static final UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->getGeneratedMessageClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 25
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->getUnknownFieldSetSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    .line 26
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    return-void
.end method

.method static filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 12

    if-nez p3, :cond_3

    return-object p4

    .line 937
    :cond_3
    instance-of v0, p2, Ljava/util/RandomAccess;

    if-eqz v0, :cond_38

    .line 939
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_d
    if-ge v1, v0, :cond_2e

    .line 941
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 942
    invoke-interface {p3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v5

    if-eqz v5, :cond_27

    if-eq v1, v2, :cond_24

    .line 944
    invoke-interface {p2, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 949
    :cond_27
    invoke-static {p0, p1, v4, p4, p5}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    :goto_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_2e
    if-eq v2, v0, :cond_37

    .line 954
    invoke-interface {p2, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_37
    return-object p4

    .line 957
    :cond_38
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3c
    :goto_3c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 958
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 959
    invoke-interface {p3, v0}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 961
    invoke-static {p0, p1, v0, p4, p5}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 963
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_3c

    :cond_5a
    return-object p4
.end method

.method private static getGeneratedMessageClass()Ljava/lang/Class;
    .registers 1

    .line 787
    :try_start_0
    const-string v0, "com.android.server.deviceconfig.internal.protobuf.GeneratedMessageV3"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUnknownFieldSetSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;
    .registers 3

    const/4 v0, 0x0

    .line 773
    :try_start_1
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->getUnknownFieldSetSchemaClass()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_8

    return-object v0

    :cond_8
    const/4 v2, 0x0

    .line 777
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_16

    return-object v1

    :catchall_16
    return-object v0
.end method

.method private static getUnknownFieldSetSchemaClass()Ljava/lang/Class;
    .registers 1

    .line 795
    :try_start_0
    const-string v0, "com.android.server.deviceconfig.internal.protobuf.UnknownFieldSetSchema"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method static mergeExtensions(Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 863
    invoke-virtual {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p2

    .line 864
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 865
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p0

    .line 866
    invoke-virtual {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;->mergeFrom(Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;)V

    :cond_11
    return-void
.end method

.method static mergeMap(Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 6

    .line 857
    invoke-static {p1, p3, p4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p3, p4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    .line 856
    invoke-interface {p0, v0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 858
    invoke-static {p1, p3, p4, p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method static mergeUnknownFields(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 872
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 873
    invoke-virtual {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 874
    invoke-virtual {p0, v0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 875
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static requireGeneratedMessage(Ljava/lang/Class;)V
    .registers 2

    .line 40
    const-class v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v0, :cond_1b

    .line 42
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_1b

    .line 43
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message classes must extend GeneratedMessageV3 or GeneratedMessageLite"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_1b
    return-void
.end method

.method static safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    if-eq p0, p1, :cond_d

    if-eqz p0, :cond_b

    .line 851
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method static storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 7

    if-nez p3, :cond_6

    .line 979
    invoke-virtual {p4, p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :cond_6
    int-to-long v0, p2

    .line 981
    invoke-virtual {p4, p3, p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    return-object p3
.end method

.method public static unknownFieldSetFullSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;
    .registers 1

    .line 764
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static unknownFieldSetLiteSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;
    .registers 1

    .line 768
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    return-object v0
.end method
