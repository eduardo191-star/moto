.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodHandleEncodedValue;
.super Ljava/lang/Object;
.source "BaseMethodHandleEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;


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
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodHandleEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 58
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 40
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodHandleEncodedValue;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 48
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    if-eqz v0, :cond_13

    .line 49
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public getValueType()I
    .registers 1

    .line 0
    const/16 p0, 0x16

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 43
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->hashCode()I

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
