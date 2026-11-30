.class public Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;
.super Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;
.source "SoapPrimitive.java"


# static fields
.field public static final NullNilElement:Ljava/lang/Object;

.field public static final NullSkip:Ljava/lang/Object;


# instance fields
.field protected name:Ljava/lang/String;

.field protected namespace:Ljava/lang/String;

.field protected value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullSkip:Ljava/lang/Object;

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullNilElement:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->namespace:Ljava/lang/String;

    .line 46
    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->name:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 51
    instance-of v0, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 54
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    .line 55
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->namespace:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->namespace:Ljava/lang/String;

    if-nez v0, :cond_1b

    if-nez v2, :cond_38

    goto :goto_21

    .line 56
    :cond_1b
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    :goto_21
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->value:Ljava/lang/Object;

    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->value:Ljava/lang/Object;

    if-nez v0, :cond_2a

    if-nez v2, :cond_38

    goto :goto_30

    .line 57
    :cond_2a
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 58
    :goto_30
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributesAreEqual(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;)Z

    move-result p0

    if-eqz p0, :cond_38

    const/4 p0, 0x1

    return p0

    :cond_38
    return v1
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 74
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 62
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->namespace:Ljava/lang/String;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_10
    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->value:Ljava/lang/Object;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method
