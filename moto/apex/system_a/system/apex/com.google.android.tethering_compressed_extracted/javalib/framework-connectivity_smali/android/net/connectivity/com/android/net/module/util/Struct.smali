.class public Landroid/net/connectivity/com/android/net/module/util/Struct;
.super Ljava/lang/Object;
.source "Struct.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/Struct$Field;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$Type;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$S64;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$U32;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$S32;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$U8;,
        Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;
    }
.end annotation


# static fields
.field private static blacklist sFieldCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Class;",
            "[",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 173
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/Struct;->sFieldCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist allFieldsFinal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;Z)Z
    .registers 7
    .param p0, "fields"    # [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .param p1, "immutable"    # Z

    .line 296
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_17

    aget-object v3, p0, v2

    .line 297
    .local v3, "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    iget-object v4, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v4

    if-eq v4, p1, :cond_14

    return v1

    .line 296
    .end local v3    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 299
    :cond_17
    const/4 v0, 0x1

    return v0
.end method

.method private static blacklist bigIntegerToU64Bytes(Ljava/math/BigInteger;Ljava/nio/ByteOrder;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)[B
    .registers 8
    .param p0, "bigInteger"    # Ljava/math/BigInteger;
    .param p1, "order"    # Ljava/nio/ByteOrder;
    .param p2, "type"    # Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    .line 380
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    .line 381
    .local v0, "bigIntegerBytes":[B
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getLast8Bytes([B)[B

    move-result-object v1

    .line 383
    .local v1, "output":[B
    sget-object v2, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-ne p2, v2, :cond_23

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p1, v2, :cond_23

    .line 384
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    const/4 v3, 0x4

    if-ge v2, v3, :cond_23

    .line 385
    aget-byte v3, v1, v2

    .line 386
    .local v3, "tmp":B
    rsub-int/lit8 v4, v2, 0x7

    aget-byte v4, v1, v4

    aput-byte v4, v1, v2

    .line 387
    rsub-int/lit8 v4, v2, 0x7

    aput-byte v3, v1, v4

    .line 384
    .end local v3    # "tmp":B
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 390
    .end local v2    # "i":I
    :cond_23
    return-object v1
.end method

.method private static blacklist checkAnnotationType(Landroid/net/connectivity/com/android/net/module/util/Struct$Field;Ljava/lang/Class;)V
    .registers 5
    .param p0, "annotation"    # Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
    .param p1, "fieldType"    # Ljava/lang/Class;

    .line 176
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_d2

    .line 230
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 227
    :pswitch_28
    const-class v0, Ljava/net/InetAddress;

    if-ne p1, v0, :cond_aa

    return-void

    .line 224
    :pswitch_2d
    const-class v0, Ljava/net/Inet6Address;

    if-ne p1, v0, :cond_aa

    return-void

    .line 221
    :pswitch_32
    const-class v0, Ljava/net/Inet4Address;

    if-ne p1, v0, :cond_aa

    return-void

    .line 218
    :pswitch_37
    const-class v0, Landroid/net/MacAddress;

    if-ne p1, v0, :cond_aa

    return-void

    .line 211
    :pswitch_3c
    const-class v0, [B

    if-ne p1, v0, :cond_aa

    .line 212
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    if-lez v0, :cond_47

    .line 216
    return-void

    .line 213
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid ByteArray size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 214
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 197
    :pswitch_64
    const-class v0, [J

    if-ne p1, v0, :cond_aa

    .line 198
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    if-lez v0, :cond_6f

    .line 202
    return-void

    .line 199
    :cond_6f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid S64Array size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 200
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 208
    :pswitch_8c
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_aa

    return-void

    .line 205
    :pswitch_91
    const-class v0, Ljava/math/BigInteger;

    if-ne p1, v0, :cond_aa

    return-void

    .line 194
    :pswitch_96
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_aa

    return-void

    .line 187
    :pswitch_9b
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_aa

    return-void

    .line 182
    :pswitch_a0
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_aa

    return-void

    .line 178
    :pswitch_a5
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_aa

    return-void

    .line 232
    :cond_aa
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid primitive data type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for annotation type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 233
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_d2
    .packed-switch 0x0
        :pswitch_a5
        :pswitch_a0
        :pswitch_9b
        :pswitch_96
        :pswitch_96
        :pswitch_91
        :pswitch_8c
        :pswitch_a0
        :pswitch_9b
        :pswitch_96
        :pswitch_64
        :pswitch_9b
        :pswitch_96
        :pswitch_96
        :pswitch_91
        :pswitch_3c
        :pswitch_37
        :pswitch_32
        :pswitch_2d
        :pswitch_28
    .end packed-switch
.end method

.method private static blacklist checkByteArraySize([BLandroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)V
    .registers 6
    .param p0, "array"    # [B
    .param p1, "fieldInfo"    # Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 728
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "null byte array for field "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 729
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    .line 730
    .local v0, "annotationArraySize":I
    array-length v1, p0

    if-ne v1, v0, :cond_26

    return-void

    .line 731
    :cond_26
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "byte array actual length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " doesn\'t match the declared array size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist getAnnotationFieldCount(Ljava/lang/Class;)I
    .registers 7
    .param p0, "clazz"    # Ljava/lang/Class;

    .line 288
    const/4 v0, 0x0

    .line 289
    .local v0, "count":I
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_18

    aget-object v4, v1, v3

    .line 290
    .local v4, "field":Ljava/lang/reflect/Field;
    const-class v5, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_15

    add-int/lit8 v0, v0, 0x1

    .line 289
    .end local v4    # "field":Ljava/lang/reflect/Field;
    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 292
    :cond_18
    return v0
.end method

.method private static blacklist getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .registers 10
    .param p0, "clazz"    # Ljava/lang/Class;

    .line 619
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->isStructSubclass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 625
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/Struct;->sFieldCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 626
    .local v0, "cachedAnnotationFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    if-eqz v0, :cond_11

    .line 627
    return-object v0

    .line 633
    :cond_11
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getAnnotationFieldCount(Ljava/lang/Class;)I

    move-result v1

    new-array v1, v1, [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 634
    .local v1, "annotationFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1d
    if-ge v4, v3, :cond_d5

    aget-object v5, v2, v4

    .line 635
    .local v5, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_2c

    goto :goto_5f

    .line 636
    :cond_2c
    const-class v6, Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    if-eqz v6, :cond_35

    goto :goto_5f

    .line 638
    :cond_35
    const-class v6, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    .line 639
    .local v6, "annotation":Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
    if-eqz v6, :cond_a2

    .line 644
    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v7

    if-ltz v7, :cond_7f

    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v7

    array-length v8, v1

    if-ge v7, v8, :cond_7f

    .line 648
    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v7

    aget-object v7, v1, v7

    if-nez v7, :cond_62

    .line 652
    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v7

    new-instance v8, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    invoke-direct {v8, v6, v5}, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;-><init>(Landroid/net/connectivity/com/android/net/module/util/Struct$Field;Ljava/lang/reflect/Field;)V

    aput-object v8, v1, v7

    .line 634
    .end local v5    # "field":Ljava/lang/reflect/Field;
    .end local v6    # "annotation":Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
    :goto_5f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 649
    .restart local v5    # "field":Ljava/lang/reflect/Field;
    .restart local v6    # "annotation":Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
    :cond_62
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicated annotation order: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 650
    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 645
    :cond_7f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Annotation order: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->order()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is negative or non-consecutive"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 640
    :cond_a2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Field "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is missing the "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-class v4, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    .line 641
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " annotation"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 654
    .end local v5    # "field":Ljava/lang/reflect/Field;
    .end local v6    # "annotation":Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
    :cond_d5
    sget-object v2, Landroid/net/connectivity/com/android/net/module/util/Struct;->sFieldCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    return-object v1

    .line 620
    .end local v0    # "cachedAnnotationFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .end local v1    # "annotationFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    :cond_db
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not a subclass of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 621
    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", its superclass is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 622
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getFieldLength(Landroid/net/connectivity/com/android/net/module/util/Struct$Field;)I
    .registers 5
    .param p0, "annotation"    # Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    .line 237
    const/4 v0, 0x0

    .line 238
    .local v0, "length":I
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_4c

    .line 278
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown type"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 275
    :pswitch_29
    const/16 v0, 0x10

    .line 276
    goto :goto_45

    .line 271
    :pswitch_2c
    const/4 v0, 0x4

    .line 272
    goto :goto_45

    .line 268
    :pswitch_2e
    const/4 v0, 0x6

    .line 269
    goto :goto_45

    .line 265
    :pswitch_30
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    .line 266
    goto :goto_45

    .line 262
    :pswitch_35
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v1

    mul-int/lit8 v0, v1, 0x8

    .line 263
    goto :goto_45

    .line 259
    :pswitch_3c
    const/16 v0, 0x8

    .line 260
    goto :goto_45

    .line 252
    :pswitch_3f
    const/4 v0, 0x4

    .line 253
    goto :goto_45

    .line 247
    :pswitch_41
    const/4 v0, 0x2

    .line 248
    goto :goto_45

    .line 242
    :pswitch_43
    const/4 v0, 0x1

    .line 243
    nop

    .line 280
    :goto_45
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->padding()I

    move-result v1

    add-int/2addr v1, v0

    return v1

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_43
        :pswitch_43
        :pswitch_41
        :pswitch_3f
        :pswitch_3c
        :pswitch_3c
        :pswitch_43
        :pswitch_41
        :pswitch_3f
        :pswitch_3c
        :pswitch_35
        :pswitch_41
        :pswitch_3f
        :pswitch_3c
        :pswitch_3c
        :pswitch_30
        :pswitch_2e
        :pswitch_2c
        :pswitch_29
        :pswitch_29
    .end packed-switch
.end method

.method private blacklist getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;
    .registers 6
    .param p1, "field"    # Ljava/lang/reflect/Field;

    .line 521
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 522
    :catch_5
    move-exception v0

    .line 523
    .local v0, "e":Ljava/lang/IllegalAccessException;
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot access field: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist getFieldValue(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Ljava/lang/Object;
    .registers 11
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .param p1, "fieldInfo"    # Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 411
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    iget-object v1, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->checkAnnotationType(Landroid/net/connectivity/com/android/net/module/util/Struct$Field;Ljava/lang/Class;)V

    .line 412
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ordinal()I

    move-result v0

    const-string v1, "illegal length of IP address"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x10

    const-wide v6, 0xffffffffL

    const v8, 0xffff

    packed-switch v0, :pswitch_data_184

    .line 508
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 497
    :pswitch_46
    new-array v0, v5, [B

    .line 498
    .local v0, "ipAddress":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 502
    :try_start_4b
    invoke-static {v2, v0}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v1
    :try_end_4f
    .catch Ljava/net/UnknownHostException; {:try_start_4b .. :try_end_4f} :catch_51

    .line 505
    .local v1, "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 503
    .end local v1    # "value":Ljava/lang/Object;
    :catch_51
    move-exception v2

    .line 504
    .local v2, "e":Ljava/net/UnknownHostException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-direct {v3, v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 480
    .end local v0    # "ipAddress":[B
    .end local v2    # "e":Ljava/net/UnknownHostException;
    :pswitch_58
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v0

    sget-object v6, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-ne v0, v6, :cond_63

    goto :goto_64

    :cond_63
    move v3, v4

    .line 481
    .local v3, "isIpv6":Z
    :goto_64
    if-eqz v3, :cond_67

    goto :goto_68

    :cond_67
    const/4 v5, 0x4

    :goto_68
    new-array v0, v5, [B

    .line 482
    .local v0, "address":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 484
    if-eqz v3, :cond_75

    .line 487
    const/4 v4, -0x1

    :try_start_70
    invoke-static {v2, v0, v4}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BI)Ljava/net/Inet6Address;

    move-result-object v1

    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_79

    .line 490
    .end local v1    # "value":Ljava/lang/Object;
    :cond_75
    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v1
    :try_end_79
    .catch Ljava/net/UnknownHostException; {:try_start_70 .. :try_end_79} :catch_7b

    .line 494
    .restart local v1    # "value":Ljava/lang/Object;
    :goto_79
    goto/16 :goto_16d

    .line 492
    .end local v1    # "value":Ljava/lang/Object;
    :catch_7b
    move-exception v2

    .line 493
    .restart local v2    # "e":Ljava/net/UnknownHostException;
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 474
    .end local v0    # "address":[B
    .end local v2    # "e":Ljava/net/UnknownHostException;
    .end local v3    # "isIpv6":Z
    :pswitch_82
    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 475
    .local v0, "macAddress":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 476
    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    .line 477
    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 469
    .end local v0    # "macAddress":[B
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_8e
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    new-array v0, v0, [B

    .line 470
    .local v0, "array":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 471
    move-object v1, v0

    .line 472
    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 466
    .end local v0    # "array":[B
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_9c
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->readBigInteger(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)Ljava/math/BigInteger;

    move-result-object v1

    .line 467
    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 459
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_a4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_ba

    .line 460
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 462
    .end local v1    # "value":Ljava/lang/Object;
    :cond_ba
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 464
    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 452
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_c4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_dc

    .line 453
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v0

    int-to-long v0, v0

    and-long/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 455
    .end local v1    # "value":Ljava/lang/Object;
    :cond_dc
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    and-long/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 457
    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 445
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_e8
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_ff

    .line 446
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v0

    and-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .restart local v1    # "value":Ljava/lang/Object;
    goto/16 :goto_16d

    .line 448
    .end local v1    # "value":Ljava/lang/Object;
    :cond_ff
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 450
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 442
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_109
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->arraysize()I

    move-result v0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->readLongArray(Ljava/nio/ByteBuffer;I)[J

    move-result-object v1

    .line 443
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 435
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_114
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 436
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 432
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_11d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    .line 433
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 429
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_126
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    .line 430
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 426
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_12f
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->readBigInteger(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)Ljava/math/BigInteger;

    move-result-object v1

    .line 427
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 439
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_136
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 440
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 423
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_13f
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    and-long/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 424
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 420
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_14a
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 421
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 417
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_154
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    .line 418
    .restart local v1    # "value":Ljava/lang/Object;
    goto :goto_16d

    .line 414
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_160
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    if-eqz v0, :cond_167

    goto :goto_168

    :cond_167
    move v3, v4

    :goto_168
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 415
    .restart local v1    # "value":Ljava/lang/Object;
    nop

    .line 512
    :goto_16d
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->padding()I

    move-result v0

    if-lez v0, :cond_183

    .line 513
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->padding()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 515
    :cond_183
    return-object v1

    :pswitch_data_184
    .packed-switch 0x0
        :pswitch_160
        :pswitch_154
        :pswitch_14a
        :pswitch_13f
        :pswitch_136
        :pswitch_12f
        :pswitch_126
        :pswitch_11d
        :pswitch_114
        :pswitch_136
        :pswitch_109
        :pswitch_e8
        :pswitch_c4
        :pswitch_a4
        :pswitch_9c
        :pswitch_8e
        :pswitch_82
        :pswitch_58
        :pswitch_58
        :pswitch_46
    .end packed-switch
.end method

.method private static blacklist getLast8Bytes([B)[B
    .registers 6
    .param p0, "input"    # [B

    .line 356
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 357
    .local v1, "tmp":[B
    array-length v2, p0

    sub-int/2addr v2, v0

    .line 359
    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    array-length v4, p0

    rsub-int/lit8 v4, v4, 0x8

    .line 361
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    array-length v4, p0

    .line 362
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 357
    invoke-static {p0, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 363
    return-object v1
.end method

.method public static blacklist getSize(Ljava/lang/Class;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/connectivity/com/android/net/module/util/Struct;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)I"
        }
    .end annotation

    .line 750
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v0

    .line 751
    .local v0, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getSizeInternal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)I

    move-result v1

    return v1
.end method

.method private static blacklist getSizeInternal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)I
    .registers 6
    .param p0, "fieldInfos"    # [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 716
    const/4 v0, 0x0

    .line 717
    .local v0, "size":I
    array-length v1, p0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v1, :cond_11

    aget-object v3, p0, v2

    .line 718
    .local v3, "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    iget-object v4, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldLength(Landroid/net/connectivity/com/android/net/module/util/Struct$Field;)I

    move-result v4

    add-int/2addr v0, v4

    .line 717
    .end local v3    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 720
    :cond_11
    return v0
.end method

.method private static blacklist hasBothMutableAndImmutableFields([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Z
    .registers 4
    .param p0, "fields"    # [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 303
    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->allFieldsFinal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;Z)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_f

    .line 304
    invoke-static {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->allFieldsFinal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;Z)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_10

    :cond_f
    move v0, v2

    .line 303
    :goto_10
    return v0
.end method

.method private static blacklist isStructSubclass(Ljava/lang/Class;)Z
    .registers 3
    .param p0, "clazz"    # Ljava/lang/Class;

    .line 284
    if-eqz p0, :cond_e

    const-class v0, Landroid/net/connectivity/com/android/net/module/util/Struct;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_e

    if-eq v0, p0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static blacklist matchConstructor(Ljava/lang/reflect/Constructor;[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Z
    .registers 7
    .param p0, "cons"    # Ljava/lang/reflect/Constructor;
    .param p1, "fields"    # [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 308
    invoke-virtual {p0}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 309
    .local v0, "paramTypes":[Ljava/lang/Class;
    array-length v1, v0

    array-length v2, p1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_a

    return v3

    .line 310
    :cond_a
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    array-length v2, v0

    if-ge v1, v2, :cond_22

    .line 311
    aget-object v2, v0, v1

    aget-object v4, p1, v1

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    return v3

    .line 310
    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 313
    .end local v1    # "i":I
    :cond_22
    const/4 v1, 0x1

    return v1
.end method

.method public static blacklist parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .registers 12
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/nio/ByteBuffer;",
            ")TT;"
        }
    .end annotation

    .line 668
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v0

    .line 669
    .local v0, "foundFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->hasBothMutableAndImmutableFields([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 673
    const/4 v1, 0x0

    .line 674
    .local v1, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v2, 0x0

    .line 675
    .local v2, "defaultConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 676
    .local v3, "constructors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_13
    if-ge v6, v4, :cond_29

    aget-object v7, v3, v6

    .line 677
    .local v7, "cons":Ljava/lang/reflect/Constructor;
    invoke-static {v7, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->matchConstructor(Ljava/lang/reflect/Constructor;[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Z

    move-result v8

    if-eqz v8, :cond_1e

    move-object v1, v7

    .line 678
    :cond_1e
    invoke-virtual {v7}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-nez v8, :cond_26

    move-object v2, v7

    .line 676
    .end local v7    # "cons":Ljava/lang/reflect/Constructor;
    :cond_26
    add-int/lit8 v6, v6, 0x1

    goto :goto_13

    .line 681
    :cond_29
    if-nez v1, :cond_36

    if-eqz v2, :cond_2e

    goto :goto_36

    .line 682
    :cond_2e
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Fail to find available constructor"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v4

    .line 684
    .restart local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :cond_36
    :goto_36
    if-eqz v1, :cond_4f

    .line 685
    array-length v4, v0

    new-array v4, v4, [Ljava/lang/Object;

    .line 686
    .local v4, "args":[Ljava/lang/Object;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3c
    array-length v6, v4

    if-ge v5, v6, :cond_4a

    .line 687
    aget-object v6, v0, v5

    invoke-static {p1, v6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldValue(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v4, v5

    .line 686
    add-int/lit8 v5, v5, 0x1

    goto :goto_3c

    .line 689
    .end local v5    # "i":I
    :cond_4a
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 692
    .end local v4    # "args":[Ljava/lang/Object;
    :cond_4f
    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 693
    .local v4, "instance":Ljava/lang/Object;
    array-length v6, v0

    :goto_56
    if-ge v5, v6, :cond_66

    aget-object v7, v0, v5

    .line 694
    .local v7, "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    iget-object v8, v7, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-static {p1, v7}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldValue(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 693
    .end local v7    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    add-int/lit8 v5, v5, 0x1

    goto :goto_56

    .line 696
    :cond_66
    return-object v4

    .line 670
    .end local v1    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v2    # "defaultConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "constructors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v4    # "instance":Ljava/lang/Object;
    :cond_67
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Class has both final and non-final fields"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v1
    :try_end_6f
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_6f} :catch_78
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_6f} :catch_78
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_6f} :catch_78
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_6f} :catch_6f

    .line 699
    .end local v0    # "foundFields":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .restart local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catch_6f
    move-exception v0

    .line 700
    .local v0, "e":Ljava/nio/BufferUnderflowException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Fail to read raw data from ByteBuffer"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 697
    .end local v0    # "e":Ljava/nio/BufferUnderflowException;
    :catch_78
    move-exception v0

    .line 698
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Fail to create a instance from constructor"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist parse(Ljava/lang/Class;[B)Ljava/lang/Object;
    .registers 4
    .param p1, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;[B)TT;"
        }
    .end annotation

    .line 710
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 711
    .local v0, "buf":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 712
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist putFieldValue(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;Ljava/lang/Object;)V
    .registers 9
    .param p0, "output"    # Ljava/nio/ByteBuffer;
    .param p1, "fieldInfo"    # Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 529
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const-wide v2, 0xffffffffL

    const v4, 0xffff

    packed-switch v0, :pswitch_data_196

    .line 611
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 603
    :pswitch_35
    instance-of v0, p2, Ljava/net/Inet4Address;

    if-eqz v0, :cond_41

    .line 604
    move-object v0, p2

    check-cast v0, Ljava/net/Inet4Address;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/InetAddressUtils;->v4MappedV6Address(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;

    move-result-object v0

    .local v0, "inetAddress":Ljava/net/InetAddress;
    goto :goto_44

    .line 606
    .end local v0    # "inetAddress":Ljava/net/InetAddress;
    :cond_41
    move-object v0, p2

    check-cast v0, Ljava/net/InetAddress;

    .line 608
    .restart local v0    # "inetAddress":Ljava/net/InetAddress;
    :goto_44
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 609
    goto/16 :goto_186

    .line 598
    .end local v0    # "inetAddress":Ljava/net/InetAddress;
    :pswitch_4d
    move-object v0, p2

    check-cast v0, Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 599
    .local v0, "address":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 600
    goto/16 :goto_186

    .line 593
    .end local v0    # "address":[B
    :pswitch_59
    move-object v0, p2

    check-cast v0, Landroid/net/MacAddress;

    invoke-virtual {v0}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v0

    .line 594
    .local v0, "macAddress":[B
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 595
    goto/16 :goto_186

    .line 589
    .end local v0    # "macAddress":[B
    :pswitch_65
    move-object v0, p2

    check-cast v0, [B

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->checkByteArraySize([BLandroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)V

    .line 590
    move-object v0, p2

    check-cast v0, [B

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 591
    goto/16 :goto_186

    .line 586
    :pswitch_73
    move-object v0, p2

    check-cast v0, Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v2

    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    invoke-static {v0, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->bigIntegerToU64Bytes(Ljava/math/BigInteger;Ljava/nio/ByteOrder;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 587
    goto/16 :goto_186

    .line 579
    :pswitch_85
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v2, :cond_9d

    .line 580
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    goto/16 :goto_186

    .line 582
    :cond_9d
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 584
    goto/16 :goto_186

    .line 571
    :pswitch_a9
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v4, :cond_c3

    .line 572
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    .line 573
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    and-long/2addr v2, v4

    long-to-int v0, v2

    .line 572
    invoke-static {v0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto/16 :goto_186

    .line 575
    :cond_c3
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    and-long/2addr v2, v4

    long-to-int v0, v2

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 577
    goto/16 :goto_186

    .line 564
    :pswitch_d1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v2, :cond_eb

    .line 565
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/2addr v0, v4

    int-to-short v0, v0

    invoke-static {v0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto/16 :goto_186

    .line 567
    :cond_eb
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/2addr v0, v4

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 569
    goto/16 :goto_186

    .line 561
    :pswitch_f9
    move-object v0, p2

    check-cast v0, [J

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeLongArrayToOutput(Ljava/nio/ByteBuffer;[J)V

    .line 562
    goto/16 :goto_186

    .line 558
    :pswitch_101
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 559
    goto/16 :goto_186

    .line 555
    :pswitch_10d
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 556
    goto/16 :goto_186

    .line 552
    :pswitch_119
    move-object v0, p2

    check-cast v0, Ljava/lang/Short;

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 553
    goto :goto_186

    .line 549
    :pswitch_124
    move-object v0, p2

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 550
    goto :goto_186

    .line 546
    :pswitch_12f
    move-object v0, p2

    check-cast v0, Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v2

    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    invoke-static {v0, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->bigIntegerToU64Bytes(Ljava/math/BigInteger;Ljava/nio/ByteOrder;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 547
    goto :goto_186

    .line 543
    :pswitch_140
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 544
    goto :goto_186

    .line 540
    :pswitch_14b
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    and-long/2addr v2, v4

    long-to-int v0, v2

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 541
    goto :goto_186

    .line 537
    :pswitch_158
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/2addr v0, v4

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 538
    goto :goto_186

    .line 534
    :pswitch_165
    move-object v0, p2

    check-cast v0, Ljava/lang/Short;

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 535
    goto :goto_186

    .line 531
    :pswitch_173
    if-eqz p2, :cond_180

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_180

    const/4 v0, 0x1

    goto :goto_181

    :cond_180
    move v0, v1

    :goto_181
    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 532
    nop

    .line 615
    :goto_186
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_187
    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->padding()I

    move-result v2

    if-ge v0, v2, :cond_195

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_187

    .line 616
    .end local v0    # "i":I
    :cond_195
    return-void

    :pswitch_data_196
    .packed-switch 0x0
        :pswitch_173
        :pswitch_165
        :pswitch_158
        :pswitch_14b
        :pswitch_140
        :pswitch_12f
        :pswitch_124
        :pswitch_119
        :pswitch_10d
        :pswitch_101
        :pswitch_f9
        :pswitch_d1
        :pswitch_a9
        :pswitch_85
        :pswitch_73
        :pswitch_65
        :pswitch_59
        :pswitch_4d
        :pswitch_4d
        :pswitch_35
    .end packed-switch
.end method

.method private static blacklist readBigInteger(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$Type;)Ljava/math/BigInteger;
    .registers 9
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .param p1, "type"    # Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    .line 328
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 329
    .local v1, "input":[B
    sget-object v2, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    const/4 v3, 0x1

    if-ne p1, v2, :cond_13

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v2

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v2, v4, :cond_13

    move v2, v3

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    .line 330
    .local v2, "reverseBytes":Z
    :goto_14
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_15
    if-ge v4, v0, :cond_27

    .line 331
    if-eqz v2, :cond_1d

    array-length v5, v1

    sub-int/2addr v5, v3

    sub-int/2addr v5, v4

    goto :goto_1e

    :cond_1d
    move v5, v4

    :goto_1e
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    aput-byte v6, v1, v5

    .line 330
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 333
    .end local v4    # "i":I
    :cond_27
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v3, v1}, Ljava/math/BigInteger;-><init>(I[B)V

    return-object v0
.end method

.method private static blacklist readLongArray(Ljava/nio/ByteBuffer;I)[J
    .registers 6
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .param p1, "arraySize"    # I

    .line 344
    new-array v0, p1, [J

    .line 345
    .local v0, "longArray":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    array-length v2, v0

    if-ge v1, v2, :cond_f

    .line 346
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 345
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 348
    .end local v1    # "i":I
    :cond_f
    return-object v0
.end method

.method private static blacklist writeLongArrayToOutput(Ljava/nio/ByteBuffer;[J)V
    .registers 6
    .param p0, "output"    # Ljava/nio/ByteBuffer;
    .param p1, "longArray"    # [J

    .line 403
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    aget-wide v2, p1, v1

    .line 404
    .local v2, "value":J
    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 403
    .end local v2    # "value":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 406
    :cond_c
    return-void
.end method

.method private blacklist writeToByteBufferInternal(Ljava/nio/ByteBuffer;[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)V
    .registers 8
    .param p1, "output"    # Ljava/nio/ByteBuffer;
    .param p2, "fieldInfos"    # [Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    .line 736
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_1c

    aget-object v2, p2, v1

    .line 737
    .local v2, "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    iget-object v3, v2, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v3

    .line 739
    .local v3, "value":Ljava/lang/Object;
    :try_start_c
    invoke-static {p1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->putFieldValue(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;Ljava/lang/Object;)V
    :try_end_f
    .catch Ljava/nio/BufferUnderflowException; {:try_start_c .. :try_end_f} :catch_13

    .line 742
    nop

    .line 736
    .end local v2    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .end local v3    # "value":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 740
    .restart local v2    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .restart local v3    # "value":Ljava/lang/Object;
    :catch_13
    move-exception v0

    .line 741
    .local v0, "e":Ljava/nio/BufferUnderflowException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v4, "Fail to fill raw data to ByteBuffer"

    invoke-direct {v1, v4, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 744
    .end local v0    # "e":Ljava/nio/BufferUnderflowException;
    .end local v2    # "fi":Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    .end local v3    # "value":Ljava/lang/Object;
    :cond_1c
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "obj"    # Ljava/lang/Object;

    .line 788
    const/4 v0, 0x0

    if-eqz p1, :cond_55

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_e

    goto :goto_55

    .line 790
    :cond_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v1

    .line 791
    .local v1, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_17
    array-length v3, v1

    if-ge v2, v3, :cond_53

    .line 793
    :try_start_1a
    aget-object v3, v1, v2

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 794
    .local v3, "value":Ljava/lang/Object;
    aget-object v4, v1, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 802
    .local v4, "otherValue":Ljava/lang/Object;
    invoke-static {v3, v4}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_1a .. :try_end_2e} :catch_35

    if-nez v5, :cond_31

    return v0

    .line 805
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "otherValue":Ljava/lang/Object;
    :cond_31
    nop

    .line 791
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 803
    :catch_35
    move-exception v0

    .line 804
    .local v0, "e":Ljava/lang/IllegalAccessException;
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot access field: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v1, v2

    iget-object v5, v5, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 807
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    .end local v2    # "i":I
    :cond_53
    const/4 v0, 0x1

    return v0

    .line 788
    .end local v1    # "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    :cond_55
    :goto_55
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 7

    .line 812
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v0

    .line 813
    .local v0, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 814
    .local v1, "values":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    array-length v3, v0

    if-ge v2, v3, :cond_36

    .line 815
    aget-object v3, v0, v2

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v3

    .line 819
    .local v3, "value":Ljava/lang/Object;
    aget-object v4, v0, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    const-class v5, [B

    if-ne v4, v5, :cond_31

    .line 820
    move-object v4, v3

    check-cast v4, [B

    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    goto :goto_33

    .line 822
    :cond_31
    aput-object v3, v1, v2

    .line 814
    .end local v3    # "value":Ljava/lang/Object;
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 825
    .end local v2    # "i":I
    :cond_36
    invoke-static {v1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v2

    return v2
.end method

.method protected final blacklist legacyWriteToBytes(Ljava/nio/ByteOrder;)[B
    .registers 5
    .param p1, "order"    # Ljava/nio/ByteOrder;

    .line 773
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v0

    .line 774
    .local v0, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getSizeInternal([Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)I

    move-result v1

    new-array v1, v1, [B

    .line 775
    .local v1, "output":[B
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 776
    .local v2, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 777
    invoke-direct {p0, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBufferInternal(Ljava/nio/ByteBuffer;[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)V

    .line 778
    return-object v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 7

    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 831
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v1

    .line 832
    .local v1, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    array-length v3, v1

    if-ge v2, v3, :cond_94

    .line 833
    aget-object v3, v1, v2

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    aget-object v3, v1, v2

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->field:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v3

    .line 835
    .local v3, "value":Ljava/lang/Object;
    if-nez v3, :cond_32

    .line 836
    const-string v4, "null"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_86

    .line 837
    :cond_32
    aget-object v4, v1, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v4

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-ne v4, v5, :cond_4f

    .line 838
    const-string v4, "0x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object v5, v3

    check-cast v5, [B

    invoke-static {v5}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_86

    .line 839
    :cond_4f
    aget-object v4, v1, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    invoke-interface {v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v4

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv4Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-eq v4, v5, :cond_7c

    aget-object v4, v1, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    .line 840
    invoke-interface {v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v4

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-eq v4, v5, :cond_7c

    aget-object v4, v1, v2

    iget-object v4, v4, Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;->annotation:Landroid/net/connectivity/com/android/net/module/util/Struct$Field;

    .line 841
    invoke-interface {v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$Field;->type()Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    move-result-object v4

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->IpAddress:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;

    if-ne v4, v5, :cond_74

    goto :goto_7c

    .line 844
    :cond_74
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_86

    .line 842
    :cond_7c
    :goto_7c
    move-object v4, v3

    check-cast v4, Ljava/net/InetAddress;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 846
    :goto_86
    array-length v4, v1

    add-int/lit8 v4, v4, -0x1

    if-eq v2, v4, :cond_90

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 832
    .end local v3    # "value":Ljava/lang/Object;
    :cond_90
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e

    .line 848
    .end local v2    # "i":I
    :cond_94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public final blacklist writeToByteBuffer(Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p1, "output"    # Ljava/nio/ByteBuffer;

    .line 760
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getClassFieldInfo(Ljava/lang/Class;)[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;

    move-result-object v0

    .line 761
    .local v0, "fieldInfos":[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBufferInternal(Ljava/nio/ByteBuffer;[Landroid/net/connectivity/com/android/net/module/util/Struct$FieldInfo;)V

    .line 762
    return-void
.end method

.method public final blacklist writeToBytes()[B
    .registers 2

    .line 783
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->legacyWriteToBytes(Ljava/nio/ByteOrder;)[B

    move-result-object v0

    return-object v0
.end method
