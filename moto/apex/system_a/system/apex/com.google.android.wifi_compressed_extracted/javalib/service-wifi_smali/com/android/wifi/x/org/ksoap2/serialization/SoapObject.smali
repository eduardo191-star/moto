.class public Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
.super Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;
.source "SoapObject.java"

# interfaces
.implements Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;
.implements Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;


# instance fields
.field protected innerText:Ljava/lang/Object;

.field protected name:Ljava/lang/String;

.field protected namespace:Ljava/lang/String;

.field protected properties:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 78
    invoke-direct {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;-><init>()V

    .line 55
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    .line 79
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->namespace:Ljava/lang/String;

    .line 80
    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    return-void
.end method

.method private propertyIndex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    if-eqz p1, :cond_26

    const/4 v0, 0x0

    .line 595
    :goto_3
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 596
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 597
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, v0}, Ljava/lang/Integer;-><init>(I)V

    return-object p0

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public addProperty(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
    .registers 3

    .line 802
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-object p0
.end method

.method public addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
    .registers 4

    .line 731
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    .line 732
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    if-nez p2, :cond_c

    .line 733
    sget-object p1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    goto :goto_10

    .line 734
    :cond_c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    :goto_10
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 735
    iput-object p2, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    .line 736
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    move-result-object p0

    return-object p0
.end method

.method public addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
    .registers 5

    .line 748
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    .line 749
    iput-object p2, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 750
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    if-nez p3, :cond_e

    .line 751
    sget-object p1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    goto :goto_12

    .line 752
    :cond_e
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    :goto_12
    iput-object p1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 753
    iput-object p3, v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    .line 754
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    move-result-object p0

    return-object p0
.end method

.method public addSoapObject(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
    .registers 3

    .line 825
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 84
    instance-of v0, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 88
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 90
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->namespace:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->namespace:Ljava/lang/String;

    .line 91
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_44

    .line 95
    :cond_1d
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    .line 96
    iget-object v2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-eq v0, v2, :cond_2c

    return v1

    :cond_2c
    move v2, v1

    :goto_2d
    if-ge v2, v0, :cond_3f

    .line 102
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 103
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->isPropertyEqual(Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_3c

    return v1

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 108
    :cond_3f
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->attributesAreEqual(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;)Z

    move-result p0

    return p0

    :cond_44
    :goto_44
    return v1
.end method

.method public getInnerText()Ljava/lang/Object;
    .registers 1

    .line 851
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->innerText:Ljava/lang/Object;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 138
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 142
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getProperty(I)Ljava/lang/Object;
    .registers 2

    .line 149
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .line 150
    instance-of p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz p1, :cond_11

    .line 151
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 153
    :cond_11
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 171
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->propertyIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 173
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getProperty(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 175
    :cond_f
    const-string p0, "illegal property: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPropertyCount()I
    .registers 1

    .line 623
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result p0

    return p0
.end method

.method public getPropertyInfo(ILcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 4

    .line 646
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .line 647
    instance-of p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz p1, :cond_29

    .line 648
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 649
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 650
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    .line 651
    iget p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    iput p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    .line 652
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 653
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 654
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    .line 655
    iget-boolean p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->multiRef:Z

    iput-boolean p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->multiRef:Z

    return-void

    :cond_29
    const/4 p1, 0x0

    .line 658
    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 659
    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    const/4 v0, 0x0

    .line 660
    iput v0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    .line 661
    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    .line 662
    iput-object p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 663
    iput-object p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    .line 664
    iput-boolean v0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->multiRef:Z

    return-void
.end method

.method public getPropertyInfo(ILjava/util/Hashtable;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 4

    .line 635
    invoke-virtual {p0, p1, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyInfo(ILcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    return-void
.end method

.method public hasProperty(Ljava/lang/String;)Z
    .registers 2

    .line 412
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->propertyIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isPropertyEqual(Ljava/lang/Object;I)Z
    .registers 5

    .line 118
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result v0

    const/4 v1, 0x0

    if-lt p2, v0, :cond_8

    return v1

    .line 121
    :cond_8
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {p0, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .line 122
    instance-of p2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz p2, :cond_39

    instance-of p2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz p2, :cond_39

    .line 125
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 126
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 127
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_38

    .line 128
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_38

    const/4 p0, 0x1

    return p0

    :cond_38
    return v1

    .line 129
    :cond_39
    instance-of p2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-eqz p2, :cond_4a

    instance-of p2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-eqz p2, :cond_4a

    .line 130
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 131
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 132
    invoke-virtual {p1, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_4a
    return v1
.end method

.method public newInstance()Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;
    .registers 6

    .line 687
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->namespace:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    move v2, v1

    .line 688
    :goto_b
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 689
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 690
    instance-of v4, v3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz v4, :cond_2f

    .line 691
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 692
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 693
    invoke-virtual {v0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    goto :goto_3c

    .line 694
    :cond_2f
    instance-of v4, v3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-eqz v4, :cond_3c

    .line 695
    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->newInstance()Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addSoapObject(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    :cond_3c
    :goto_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 698
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v2

    if-ge v1, v2, :cond_53

    .line 699
    new-instance v2, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 700
    invoke-virtual {p0, v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 703
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    :cond_53
    return-object v0
.end method

.method public setInnerText(Ljava/lang/Object;)V
    .registers 2

    .line 855
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->innerText:Ljava/lang/Object;

    return-void
.end method

.method public setProperty(ILjava/lang/Object;)V
    .registers 3

    .line 715
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .line 716
    instance-of p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz p1, :cond_f

    .line 717
    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-virtual {p0, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setValue(Ljava/lang/Object;)V

    :cond_f
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 833
    new-instance v0, Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "{"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 834
    :goto_1b
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result v3

    if-ge v1, v3, :cond_55

    .line 835
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->properties:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 836
    instance-of v4, v3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    if-eqz v4, :cond_49

    .line 837
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    .line 838
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "="

    .line 839
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 840
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getProperty(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v3, "; "

    .line 841
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_52

    .line 843
    :cond_49
    check-cast v3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 846
    :cond_55
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 847
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
