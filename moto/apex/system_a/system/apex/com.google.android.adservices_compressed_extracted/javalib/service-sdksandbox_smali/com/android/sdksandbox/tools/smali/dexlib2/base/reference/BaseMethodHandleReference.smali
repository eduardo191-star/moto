.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;
.source "BaseMethodHandleReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)I
    .registers 4

    .line 62
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 65
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 66
    instance-of v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_2e

    .line 69
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v0

    instance-of v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    if-nez v0, :cond_21

    const/4 p0, -0x1

    return p0

    .line 72
    :cond_21
    check-cast p0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)I

    move-result p0

    return p0

    .line 74
    :cond_2e
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v0

    instance-of v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_38

    const/4 p0, 0x1

    return p0

    .line 77
    :cond_38
    check-cast p0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 41
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_23

    .line 52
    instance-of v1, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    if-eqz v1, :cond_23

    .line 53
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    .line 54
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v1

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v2

    if-ne v1, v2, :cond_23

    .line 55
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 45
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 46
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 82
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getMethodHandle(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
