.class public interface abstract Ljava/lang/constant/ClassDesc;
.super Ljava/lang/Object;
.source "ClassDesc.java"

# interfaces
.implements Ljava/lang/constant/ConstantDesc;
.implements Ljava/lang/invoke/TypeDescriptor$OfField;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/constant/ConstantDesc;",
        "Ljava/lang/invoke/TypeDescriptor$OfField<",
        "Ljava/lang/constant/ClassDesc;",
        ">;"
    }
.end annotation


# direct methods
.method public static blacklist of(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 84
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/constant/ConstantUtils;->validateBinaryClassName(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/constant/ConstantUtils;->binaryToInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ClassDesc;->ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist of(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/constant/ClassDesc;
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "className"    # Ljava/lang/String;

    .line 133
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/constant/ConstantUtils;->validateBinaryClassName(Ljava/lang/String;)Ljava/lang/String;

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 135
    invoke-static {p1}, Ljava/lang/constant/ClassDesc;->of(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0

    .line 137
    :cond_14
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/constant/ConstantUtils;->validateMemberName(Ljava/lang/String;Z)Ljava/lang/String;

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/constant/ConstantUtils;->binaryToInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ClassDesc;->ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;
    .registers 4
    .param p0, "descriptor"    # Ljava/lang/String;

    .line 169
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 174
    invoke-static {p0}, Ljava/lang/constant/ConstantUtils;->arrayDepth(Ljava/lang/String;)I

    move-result v0

    .line 175
    .local v0, "depth":I
    const/16 v1, 0xff

    if-gt v0, v1, :cond_24

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1e

    .line 181
    new-instance v1, Ljava/lang/constant/PrimitiveClassDescImpl;

    invoke-direct {v1, p0}, Ljava/lang/constant/PrimitiveClassDescImpl;-><init>(Ljava/lang/String;)V

    goto :goto_23

    .line 182
    :cond_1e
    new-instance v1, Ljava/lang/constant/ReferenceClassDescImpl;

    invoke-direct {v1, p0}, Ljava/lang/constant/ReferenceClassDescImpl;-><init>(Ljava/lang/String;)V

    .line 180
    :goto_23
    return-object v1

    .line 176
    :cond_24
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Cannot create an array type descriptor with more than 255 dimensions"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 171
    .end local v0    # "depth":I
    :cond_2c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not a valid reference type descriptor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist arrayType()Ljava/lang/constant/ClassDesc;
    .registers 4

    .line 195
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ConstantUtils;->arrayDepth(Ljava/lang/String;)I

    move-result v0

    .line 196
    .local v0, "depth":I
    const/16 v1, 0xff

    if-ge v0, v1, :cond_12

    .line 201
    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/lang/constant/ClassDesc;->arrayType(I)Ljava/lang/constant/ClassDesc;

    move-result-object v1

    return-object v1

    .line 197
    :cond_12
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot create an array type descriptor with more than 255 dimensions"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist arrayType(I)Ljava/lang/constant/ClassDesc;
    .registers 8
    .param p1, "rank"    # I

    .line 217
    if-lez p1, :cond_59

    .line 221
    :try_start_2
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ConstantUtils;->arrayDepth(Ljava/lang/String;)I

    move-result v0

    .line 222
    .local v0, "currentDepth":I
    invoke-static {v0, p1}, Ljava/lang/Math;->addExact(II)I

    move-result v1
    :try_end_e
    .catch Ljava/lang/ArithmeticException; {:try_start_2 .. :try_end_e} :catch_50

    .line 223
    .local v1, "netRank":I
    const/16 v2, 0xff

    if-gt v1, v2, :cond_31

    .line 230
    .end local v0    # "currentDepth":I
    nop

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-static {v2, p1}, Ljava/lang/constant/ClassDesc$$ExternalSyntheticBackport0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ClassDesc;->ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0

    .line 224
    .restart local v0    # "currentDepth":I
    :cond_31
    :try_start_31
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rank: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " exceeds maximum supported dimension of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/lang/constant/ClassDesc;
    .end local p1    # "rank":I
    throw v3
    :try_end_50
    .catch Ljava/lang/ArithmeticException; {:try_start_31 .. :try_end_50} :catch_50

    .line 228
    .end local v0    # "currentDepth":I
    .end local v1    # "netRank":I
    .restart local p0    # "this":Ljava/lang/constant/ClassDesc;
    .restart local p1    # "rank":I
    :catch_50
    move-exception v0

    .line 229
    .local v0, "ae":Ljava/lang/ArithmeticException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Integer overflow in rank computation"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 218
    .end local v0    # "ae":Ljava/lang/ArithmeticException;
    :cond_59
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rank "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is not a positive value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic whitelist test-api arrayType()Ljava/lang/invoke/TypeDescriptor$OfField;
    .registers 2

    .line 63
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->arrayType()Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0
.end method

.method public blacklist componentType()Ljava/lang/constant/ClassDesc;
    .registers 3

    .line 319
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isArray()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ClassDesc;->ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return-object v0
.end method

.method public bridge synthetic whitelist test-api componentType()Ljava/lang/invoke/TypeDescriptor$OfField;
    .registers 2

    .line 63
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->componentType()Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0
.end method

.method public abstract whitelist test-api descriptorString()Ljava/lang/String;
.end method

.method public blacklist displayName()Ljava/lang/String;
    .registers 5

    .line 349
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 350
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lsun/invoke/util/Wrapper;->forBasicType(C)Lsun/invoke/util/Wrapper;

    move-result-object v0

    invoke-virtual {v0}, Lsun/invoke/util/Wrapper;->primitiveSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 351
    :cond_18
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isClassOrInterface()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 352
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 353
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    .line 352
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 355
    :cond_40
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isArray()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 356
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ConstantUtils;->arrayDepth(Ljava/lang/String;)I

    move-result v0

    .line 357
    .local v0, "depth":I
    move-object v1, p0

    .line 358
    .local v1, "c":Ljava/lang/constant/ClassDesc;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_50
    if-ge v2, v0, :cond_59

    .line 359
    invoke-interface {v1}, Ljava/lang/constant/ClassDesc;->componentType()Ljava/lang/constant/ClassDesc;

    move-result-object v1

    .line 358
    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    :cond_59
    nop

    .line 360
    .end local v2    # "i":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/lang/constant/ClassDesc;->displayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "[]"

    invoke-static {v3, v0}, Ljava/lang/constant/ClassDesc$$ExternalSyntheticBackport0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 363
    .end local v0    # "depth":I
    .end local v1    # "c":Ljava/lang/constant/ClassDesc;
    :cond_74
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract whitelist test-api equals(Ljava/lang/Object;)Z
.end method

.method public whitelist test-api isArray()Z
    .registers 3

    .line 290
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isClassOrInterface()Z
    .registers 3

    .line 308
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api isPrimitive()Z
    .registers 3

    .line 299
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method public blacklist nested(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;
    .registers 4
    .param p1, "nestedName"    # Ljava/lang/String;

    .line 252
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/constant/ConstantUtils;->validateMemberName(Ljava/lang/String;Z)Ljava/lang/String;

    .line 253
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isClassOrInterface()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/constant/ConstantUtils;->dropLastChar(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ClassDesc;->ofDescriptor(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    return-object v0

    .line 254
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Outer class is not a class or interface type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs blacklist nested(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/constant/ClassDesc;
    .registers 7
    .param p1, "firstNestedName"    # Ljava/lang/String;
    .param p2, "moreNestedNames"    # [Ljava/lang/String;

    .line 272
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isClassOrInterface()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 274
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/constant/ConstantUtils;->validateMemberName(Ljava/lang/String;Z)Ljava/lang/String;

    .line 275
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    array-length v1, p2

    move v2, v0

    :goto_f
    if-ge v2, v1, :cond_19

    aget-object v3, p2, v2

    .line 277
    .local v3, "addNestedNames":Ljava/lang/String;
    invoke-static {v3, v0}, Ljava/lang/constant/ConstantUtils;->validateMemberName(Ljava/lang/String;Z)Ljava/lang/String;

    .line 276
    .end local v3    # "addNestedNames":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 279
    :cond_19
    array-length v0, p2

    if-nez v0, :cond_21

    .line 280
    invoke-interface {p0, p1}, Ljava/lang/constant/ClassDesc;->nested(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    goto :goto_46

    .line 281
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ""

    const-string v3, "$"

    invoke-static {v3, v3, v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/lang/constant/ClassDesc;->nested(Ljava/lang/String;)Ljava/lang/constant/ClassDesc;

    move-result-object v0

    .line 279
    :goto_46
    return-object v0

    .line 273
    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Outer class is not a class or interface type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist packageName()Ljava/lang/String;
    .registers 5

    .line 330
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->isClassOrInterface()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_9

    .line 331
    return-object v1

    .line 332
    :cond_9
    invoke-interface {p0}, Ljava/lang/constant/ClassDesc;->descriptorString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ConstantUtils;->dropFirstAndLastChar(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/constant/ConstantUtils;->internalToBinary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 333
    .local v0, "className":Ljava/lang/String;
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 334
    .local v2, "index":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1f

    goto :goto_24

    :cond_1f
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_24
    return-object v1
.end method

.method public abstract blacklist resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandles$Lookup;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation
.end method

.method public bridge synthetic blacklist resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 63
    invoke-interface {p0, p1}, Ljava/lang/constant/ClassDesc;->resolveConstantDesc(Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method
