.class public Lcom/android/uwb/Coordinates;
.super Ljava/lang/Object;
.source "Coordinates.java"


# instance fields
.field private x:Ljava/math/BigDecimal;

.field private y:Ljava/math/BigDecimal;

.field private z:Ljava/math/BigDecimal;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/uwb/Coordinates;
    .registers 5

    .line 54
    new-instance v0, Lcom/android/uwb/Coordinates;

    invoke-direct {v0}, Lcom/android/uwb/Coordinates;-><init>()V

    .line 56
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 58
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_61

    if-eq v1, v3, :cond_61

    .line 60
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 61
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 62
    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 63
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 64
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-virtual {v0, v2}, Lcom/android/uwb/Coordinates;->setX(Ljava/math/BigDecimal;)V

    goto :goto_8

    .line 66
    :cond_33
    const-string v2, "y"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 67
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 68
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0, v2}, Lcom/android/uwb/Coordinates;->setY(Ljava/math/BigDecimal;)V

    goto :goto_8

    .line 70
    :cond_48
    const-string v2, "z"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 71
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 72
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0, v2}, Lcom/android/uwb/Coordinates;->setZ(Ljava/math/BigDecimal;)V

    goto :goto_8

    .line 75
    :cond_5d
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_61
    if-ne v1, v3, :cond_64

    return-object v0

    .line 79
    :cond_64
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "Coordinates is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getX()Ljava/math/BigDecimal;
    .registers 1

    .line 9
    iget-object p0, p0, Lcom/android/uwb/Coordinates;->x:Ljava/math/BigDecimal;

    return-object p0
.end method

.method public getY()Ljava/math/BigDecimal;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/android/uwb/Coordinates;->y:Ljava/math/BigDecimal;

    return-object p0
.end method

.method public getZ()Ljava/math/BigDecimal;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/uwb/Coordinates;->z:Ljava/math/BigDecimal;

    return-object p0
.end method

.method public setX(Ljava/math/BigDecimal;)V
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/android/uwb/Coordinates;->x:Ljava/math/BigDecimal;

    return-void
.end method

.method public setY(Ljava/math/BigDecimal;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/android/uwb/Coordinates;->y:Ljava/math/BigDecimal;

    return-void
.end method

.method public setZ(Ljava/math/BigDecimal;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/android/uwb/Coordinates;->z:Ljava/math/BigDecimal;

    return-void
.end method
