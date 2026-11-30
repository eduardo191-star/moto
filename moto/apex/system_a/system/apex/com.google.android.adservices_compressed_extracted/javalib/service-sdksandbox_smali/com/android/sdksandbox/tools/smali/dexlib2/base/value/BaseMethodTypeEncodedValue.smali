.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodTypeEncodedValue;
.super Ljava/lang/Object;
.source "BaseMethodTypeEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I
    .registers 4

    .line 56
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodTypeEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 58
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 40
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodTypeEncodedValue;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 48
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    if-eqz v0, :cond_13

    .line 49
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public getValueType()I
    .registers 1

    .line 0
    const/16 p0, 0x15

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 43
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 67
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
