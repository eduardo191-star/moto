.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement;
.super Ljava/lang/Object;
.source "BaseAnnotationElement.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;


# static fields
.field public static final BY_NAME:Ljava/util/Comparator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement$1;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement$1;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement;->BY_NAME:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;)I
    .registers 4

    .line 57
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 59
    :cond_f
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 38
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement;->compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_27

    .line 47
    instance-of v1, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;

    if-eqz v1, :cond_27

    .line 48
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;

    .line 49
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 50
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    const/4 p0, 0x1

    return p0

    :cond_27
    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 41
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 42
    invoke-interface {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
