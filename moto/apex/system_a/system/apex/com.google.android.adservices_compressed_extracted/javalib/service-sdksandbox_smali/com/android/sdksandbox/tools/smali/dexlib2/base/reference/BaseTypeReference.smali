.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseTypeReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;
.source "BaseTypeReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;-><init>()V

    return-void
.end method


# virtual methods
.method public charAt(I)C
    .registers 2

    .line 63
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method public compareTo(Ljava/lang/CharSequence;)I
    .registers 2

    .line 59
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 38
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseTypeReference;->compareTo(Ljava/lang/CharSequence;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-eqz p1, :cond_26

    .line 47
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;

    if-eqz v0, :cond_15

    .line 48
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 50
    :cond_15
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_26

    .line 51
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 41
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public length()I
    .registers 1

    .line 62
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 3

    .line 64
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 67
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getType(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
