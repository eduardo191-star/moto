.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodEncodedValue;
.super Ljava/lang/Object;
.source "BaseMethodEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I
    .registers 4

    .line 57
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 59
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 41
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodEncodedValue;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 49
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    if-eqz v0, :cond_13

    .line 50
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public getValueType()I
    .registers 1

    .line 0
    const/16 p0, 0x1a

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 44
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 65
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
