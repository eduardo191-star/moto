.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;
.source "BaseMethodProtoReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseReference;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)I
    .registers 4

    .line 62
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 65
    :cond_f
    invoke-static {}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;->usingToStringOrdering()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object p1

    .line 64
    invoke-static {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;->compareAsIterable(Ljava/util/Comparator;Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 42
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 52
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    .line 53
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    .line 54
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 55
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils;->listEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 46
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 47
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 69
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
