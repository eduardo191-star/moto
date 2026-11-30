.class public final Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
.super Ljava/lang/Object;
.source "FieldInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/FieldInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist cachedSizeField:Ljava/lang/reflect/Field;

.field private blacklist enforceUtf8:Z

.field private blacklist enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

.field private blacklist field:Ljava/lang/reflect/Field;

.field private blacklist fieldNumber:I

.field private blacklist mapDefaultEntry:Ljava/lang/Object;

.field private blacklist oneof:Landroid/net/http/internal/com/google/protobuf/OneofInfo;

.field private blacklist oneofStoredType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private blacklist presenceField:Ljava/lang/reflect/Field;

.field private blacklist presenceMask:I

.field private blacklist required:Z

.field private blacklist type:Landroid/net/http/internal/com/google/protobuf/FieldType;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/FieldInfo-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .registers 9

    .line 519
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneof:Landroid/net/http/internal/com/google/protobuf/OneofInfo;

    if-eqz v0, :cond_15

    .line 520
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneof:Landroid/net/http/internal/com/google/protobuf/OneofInfo;

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneofStoredType:Ljava/lang/Class;

    iget-boolean v5, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enforceUtf8:Z

    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forOneofMemberField(ILandroid/net/http/internal/com/google/protobuf/FieldType;Landroid/net/http/internal/com/google/protobuf/OneofInfo;Ljava/lang/Class;ZLandroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 523
    :cond_15
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->mapDefaultEntry:Ljava/lang/Object;

    if-eqz v0, :cond_26

    .line 524
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->mapDefaultEntry:Ljava/lang/Object;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forMapField(Ljava/lang/reflect/Field;ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 526
    :cond_26
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_52

    .line 527
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->required:Z

    .line 531
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    .line 527
    if-eqz v0, :cond_41

    .line 528
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceField:Ljava/lang/reflect/Field;

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceMask:I

    iget-boolean v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enforceUtf8:Z

    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forLegacyRequiredField(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Ljava/lang/reflect/Field;IZLandroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 531
    :cond_41
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceField:Ljava/lang/reflect/Field;

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceMask:I

    iget-boolean v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enforceUtf8:Z

    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forExplicitPresenceField(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Ljava/lang/reflect/Field;IZLandroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 535
    :cond_52
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    .line 543
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->cachedSizeField:Ljava/lang/reflect/Field;

    .line 535
    if-eqz v0, :cond_75

    .line 536
    nop

    .line 539
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    .line 536
    if-nez v1, :cond_68

    .line 537
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forFieldWithEnumVerifier(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 539
    :cond_68
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->cachedSizeField:Ljava/lang/reflect/Field;

    invoke-static {v0, v1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forPackedFieldWithEnumVerifier(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/reflect/Field;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 543
    :cond_75
    nop

    .line 546
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    .line 543
    if-nez v1, :cond_85

    .line 544
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-boolean v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enforceUtf8:Z

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forField(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Z)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0

    .line 546
    :cond_85
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->cachedSizeField:Ljava/lang/reflect/Field;

    invoke-static {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->forPackedField(Ljava/lang/reflect/Field;ILandroid/net/http/internal/com/google/protobuf/FieldType;Ljava/lang/reflect/Field;)Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    move-result-object v0

    return-object v0
.end method

.method public blacklist withCachedSizeField(Ljava/lang/reflect/Field;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "cachedSizeField"    # Ljava/lang/reflect/Field;

    .line 514
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->cachedSizeField:Ljava/lang/reflect/Field;

    .line 515
    return-object p0
.end method

.method public blacklist withEnforceUtf8(Z)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "enforceUtf8"    # Z

    .line 504
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enforceUtf8:Z

    .line 505
    return-object p0
.end method

.method public blacklist withEnumVerifier(Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "enumVerifier"    # Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    .line 509
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->enumVerifier:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    .line 510
    return-object p0
.end method

.method public blacklist withField(Ljava/lang/reflect/Field;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 4
    .param p1, "field"    # Ljava/lang/reflect/Field;

    .line 449
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneof:Landroid/net/http/internal/com/google/protobuf/OneofInfo;

    if-nez v0, :cond_7

    .line 452
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    .line 453
    return-object p0

    .line 450
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot set field when building a oneof."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist withFieldNumber(I)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "fieldNumber"    # I

    .line 464
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->fieldNumber:I

    .line 465
    return-object p0
.end method

.method public blacklist withMapDefaultEntry(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "mapDefaultEntry"    # Ljava/lang/Object;

    .line 499
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->mapDefaultEntry:Ljava/lang/Object;

    .line 500
    return-object p0
.end method

.method public blacklist withOneof(Landroid/net/http/internal/com/google/protobuf/OneofInfo;Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 5
    .param p1, "oneof"    # Landroid/net/http/internal/com/google/protobuf/OneofInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/OneofInfo;",
            "Ljava/lang/Class<",
            "*>;)",
            "Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;"
        }
    .end annotation

    .line 484
    .local p2, "oneofStoredType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->field:Ljava/lang/reflect/Field;

    if-nez v0, :cond_d

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_d

    .line 488
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneof:Landroid/net/http/internal/com/google/protobuf/OneofInfo;

    .line 489
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->oneofStoredType:Ljava/lang/Class;

    .line 490
    return-object p0

    .line 485
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot set oneof when field or presenceField have been provided"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist withPresence(Ljava/lang/reflect/Field;I)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 4
    .param p1, "presenceField"    # Ljava/lang/reflect/Field;
    .param p2, "presenceMask"    # I

    .line 470
    const-string v0, "presenceField"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceField:Ljava/lang/reflect/Field;

    .line 471
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->presenceMask:I

    .line 472
    return-object p0
.end method

.method public blacklist withRequired(Z)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "required"    # Z

    .line 494
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->required:Z

    .line 495
    return-object p0
.end method

.method public blacklist withType(Landroid/net/http/internal/com/google/protobuf/FieldType;)Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;
    .registers 2
    .param p1, "type"    # Landroid/net/http/internal/com/google/protobuf/FieldType;

    .line 458
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldInfo$Builder;->type:Landroid/net/http/internal/com/google/protobuf/FieldType;

    .line 459
    return-object p0
.end method
