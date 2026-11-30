.class public abstract Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;
.super Ljava/lang/Object;
.source "AttributeContainer.java"

# interfaces
.implements Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;


# instance fields
.field protected attributes:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    return-void
.end method

.method private attributeIndex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    const/4 v0, 0x0

    .line 181
    :goto_1
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 182
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 183
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, v0}, Ljava/lang/Integer;-><init>(I)V

    return-object p0

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    .registers 2

    .line 292
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const/4 v0, 0x0

    .line 242
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 254
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 255
    iput-object p2, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 256
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    if-nez p3, :cond_e

    .line 257
    sget-object p1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    goto :goto_12

    :cond_e
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    :goto_12
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 258
    iput-object p3, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    .line 259
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    return-void
.end method

.method protected attributesAreEqual(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;)Z
    .registers 8

    .line 215
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v0

    .line 216
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    return v2

    :cond_c
    move v1, v2

    :goto_d
    if-ge v1, v0, :cond_38

    .line 221
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    .line 222
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 223
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_26

    return v2

    .line 226
    :cond_26
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeSafely(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 227
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    return v2

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_38
    const/4 p0, 0x1

    return p0
.end method

.method public getAttribute(I)Ljava/lang/Object;
    .registers 2

    .line 29
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getAttribute(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    .registers 3

    .line 0
    return-void
.end method

.method public getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 74
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributeIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 76
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttribute(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :cond_13
    const-string p0, "illegal property: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributeCount()I
    .registers 1

    .line 205
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result p0

    return p0
.end method

.method public getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    .registers 3

    .line 16
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    .line 17
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 18
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    .line 19
    iget p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    iput p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    .line 20
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 21
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 22
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p0

    iput-object p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    return-void
.end method

.method public getAttributeSafely(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 123
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributeIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 125
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttribute(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributeSafelyAsString(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 155
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributeIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 157
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttribute(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 159
    :cond_13
    const-string p0, ""

    return-object p0
.end method

.method public hasAttribute(Ljava/lang/String;)Z
    .registers 2

    .line 99
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributeIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public setAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    .registers 2

    .line 0
    return-void
.end method
