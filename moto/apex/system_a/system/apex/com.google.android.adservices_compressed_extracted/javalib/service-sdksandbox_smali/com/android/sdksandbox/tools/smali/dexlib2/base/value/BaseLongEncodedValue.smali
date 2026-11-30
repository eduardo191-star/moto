.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseLongEncodedValue;
.super Ljava/lang/Object;
.source "BaseLongEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;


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

    .line 59
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseLongEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 61
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 41
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseLongEncodedValue;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 51
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 52
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v2

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v1
.end method

.method public getValueType()I
    .registers 1

    .line 0
    const/4 p0, 0x6

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 44
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    long-to-int p0, v0

    mul-int/lit8 p0, p0, 0x1f

    const/16 v2, 0x20

    ushr-long/2addr v0, v2

    long-to-int v0, v0

    add-int/2addr p0, v0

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
