.class public Lcom/android/server/policy/devicestate/config/DeviceState;
.super Ljava/lang/Object;
.source "DeviceState.java"


# instance fields
.field private conditions:Lcom/android/server/policy/devicestate/config/Conditions;

.field private identifier:Ljava/math/BigInteger;

.field private name:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private properties:Lcom/android/server/policy/devicestate/config/Properties;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/policy/devicestate/config/DeviceState;
    .registers 8
    .param p0, "_parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Ljavax/xml/datatype/DatatypeConfigurationException;
        }
    .end annotation

    .line 70
    new-instance v0, Lcom/android/server/policy/devicestate/config/DeviceState;

    invoke-direct {v0}, Lcom/android/server/policy/devicestate/config/DeviceState;-><init>()V

    .line 71
    .local v0, "_instance":Lcom/android/server/policy/devicestate/config/DeviceState;
    const/4 v1, 0x0

    .line 72
    .local v1, "_raw":Ljava/lang/String;
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    .line 74
    .local v2, "outerDepth":I
    :goto_a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    move v4, v3

    .local v4, "type":I
    const/4 v5, 0x1

    const/4 v6, 0x3

    if-eq v3, v5, :cond_6e

    if-eq v4, v6, :cond_6e

    .line 76
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    const/4 v5, 0x2

    if-eq v3, v5, :cond_1d

    goto :goto_a

    .line 77
    :cond_1d
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 78
    .local v3, "_tagName":Ljava/lang/String;
    const-string/jumbo v5, "identifier"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 79
    invoke-static {p0}, Lcom/android/server/policy/devicestate/config/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 80
    new-instance v5, Ljava/math/BigInteger;

    invoke-direct {v5, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 81
    .local v5, "_value":Ljava/math/BigInteger;
    invoke-virtual {v0, v5}, Lcom/android/server/policy/devicestate/config/DeviceState;->setIdentifier(Ljava/math/BigInteger;)V

    .line 82
    .end local v5    # "_value":Ljava/math/BigInteger;
    goto :goto_6d

    :cond_37
    const-string/jumbo v5, "name"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 83
    invoke-static {p0}, Lcom/android/server/policy/devicestate/config/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 84
    move-object v5, v1

    .line 85
    .local v5, "_value":Ljava/lang/String;
    invoke-virtual {v0, v5}, Lcom/android/server/policy/devicestate/config/DeviceState;->setName(Ljava/lang/String;)V

    .line 86
    .end local v5    # "_value":Ljava/lang/String;
    goto :goto_6d

    :cond_49
    const-string/jumbo v5, "properties"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5a

    .line 87
    invoke-static {p0}, Lcom/android/server/policy/devicestate/config/Properties;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/policy/devicestate/config/Properties;

    move-result-object v5

    .line 88
    .local v5, "_value":Lcom/android/server/policy/devicestate/config/Properties;
    invoke-virtual {v0, v5}, Lcom/android/server/policy/devicestate/config/DeviceState;->setProperties(Lcom/android/server/policy/devicestate/config/Properties;)V

    .line 89
    .end local v5    # "_value":Lcom/android/server/policy/devicestate/config/Properties;
    goto :goto_6d

    :cond_5a
    const-string v5, "conditions"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6a

    .line 90
    invoke-static {p0}, Lcom/android/server/policy/devicestate/config/Conditions;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/policy/devicestate/config/Conditions;

    move-result-object v5

    .line 91
    .local v5, "_value":Lcom/android/server/policy/devicestate/config/Conditions;
    invoke-virtual {v0, v5}, Lcom/android/server/policy/devicestate/config/DeviceState;->setConditions(Lcom/android/server/policy/devicestate/config/Conditions;)V

    .line 92
    .end local v5    # "_value":Lcom/android/server/policy/devicestate/config/Conditions;
    goto :goto_6d

    .line 93
    :cond_6a
    invoke-static {p0}, Lcom/android/server/policy/devicestate/config/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 95
    .end local v3    # "_tagName":Ljava/lang/String;
    :goto_6d
    goto :goto_a

    .line 96
    :cond_6e
    if-ne v4, v6, :cond_71

    .line 99
    return-object v0

    .line 97
    :cond_71
    new-instance v3, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v5, "DeviceState is not closed"

    invoke-direct {v3, v5}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw v3
.end method


# virtual methods
.method public getConditions()Lcom/android/server/policy/devicestate/config/Conditions;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->conditions:Lcom/android/server/policy/devicestate/config/Conditions;

    return-object v0
.end method

.method public getIdentifier()Ljava/math/BigInteger;
    .registers 2

    .line 10
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->identifier:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getProperties()Lcom/android/server/policy/devicestate/config/Properties;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->properties:Lcom/android/server/policy/devicestate/config/Properties;

    return-object v0
.end method

.method hasConditions()Z
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->conditions:Lcom/android/server/policy/devicestate/config/Conditions;

    if-nez v0, :cond_6

    .line 60
    const/4 v0, 0x0

    return v0

    .line 62
    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method hasIdentifier()Z
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->identifier:Ljava/math/BigInteger;

    if-nez v0, :cond_6

    .line 15
    const/4 v0, 0x0

    return v0

    .line 17
    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method hasName()Z
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->name:Ljava/lang/String;

    if-nez v0, :cond_6

    .line 30
    const/4 v0, 0x0

    return v0

    .line 32
    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method hasProperties()Z
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->properties:Lcom/android/server/policy/devicestate/config/Properties;

    if-nez v0, :cond_6

    .line 45
    const/4 v0, 0x0

    return v0

    .line 47
    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method public setConditions(Lcom/android/server/policy/devicestate/config/Conditions;)V
    .registers 2
    .param p1, "conditions"    # Lcom/android/server/policy/devicestate/config/Conditions;

    .line 66
    iput-object p1, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->conditions:Lcom/android/server/policy/devicestate/config/Conditions;

    .line 67
    return-void
.end method

.method public setIdentifier(Ljava/math/BigInteger;)V
    .registers 2
    .param p1, "identifier"    # Ljava/math/BigInteger;

    .line 21
    iput-object p1, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->identifier:Ljava/math/BigInteger;

    .line 22
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 36
    iput-object p1, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->name:Ljava/lang/String;

    .line 37
    return-void
.end method

.method public setProperties(Lcom/android/server/policy/devicestate/config/Properties;)V
    .registers 2
    .param p1, "properties"    # Lcom/android/server/policy/devicestate/config/Properties;

    .line 51
    iput-object p1, p0, Lcom/android/server/policy/devicestate/config/DeviceState;->properties:Lcom/android/server/policy/devicestate/config/Properties;

    .line 52
    return-void
.end method
