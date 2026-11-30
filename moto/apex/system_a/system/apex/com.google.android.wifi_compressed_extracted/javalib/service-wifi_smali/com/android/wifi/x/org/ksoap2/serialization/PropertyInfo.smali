.class public Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;
.super Ljava/lang/Object;
.source "PropertyInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final BOOLEAN_CLASS:Ljava/lang/Class;

.field public static final INTEGER_CLASS:Ljava/lang/Class;

.field public static final LONG_CLASS:Ljava/lang/Class;

.field public static final OBJECT_CLASS:Ljava/lang/Class;

.field public static final OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

.field public static final STRING_CLASS:Ljava/lang/Class;

.field public static final VECTOR_CLASS:Ljava/lang/Class;


# instance fields
.field public elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

.field public flags:I

.field public multiRef:Z

.field public name:Ljava/lang/String;

.field public namespace:Ljava/lang/String;

.field public type:Ljava/lang/Object;

.field protected value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    .line 39
    const-string v0, ""

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->STRING_CLASS:Ljava/lang/Class;

    .line 40
    new-instance v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->INTEGER_CLASS:Ljava/lang/Class;

    .line 41
    new-instance v0, Ljava/lang/Long;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->LONG_CLASS:Ljava/lang/Class;

    .line 42
    new-instance v0, Ljava/lang/Boolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->BOOLEAN_CLASS:Ljava/lang/Class;

    .line 43
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->VECTOR_CLASS:Ljava/lang/Class;

    .line 44
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    sget-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 90
    sget-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    const/4 v0, 0x0

    .line 92
    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 93
    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 3

    .line 246
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 247
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 248
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 249
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->flush()V

    .line 250
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->close()V

    .line 254
    new-instance p0, Ljava/io/ObjectInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 255
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 256
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p0
    :try_end_25
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_25} :catch_30
    .catch Ljava/io/NotSerializableException; {:try_start_0 .. :try_end_25} :catch_2b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_25} :catch_26

    return-object p0

    :catch_26
    move-exception p0

    .line 265
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_34

    :catch_2b
    move-exception p0

    .line 262
    invoke-virtual {p0}, Ljava/io/NotSerializableException;->printStackTrace()V

    goto :goto_34

    :catch_30
    move-exception p0

    .line 259
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_34
    const/4 p0, 0x0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 152
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 169
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 1

    .line 203
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 161
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .registers 2

    .line 178
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/Object;)V
    .registers 2

    .line 195
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .registers 2

    .line 212
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 222
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 223
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 224
    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 225
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->value:Ljava/lang/Object;

    if-eqz p0, :cond_17

    .line 227
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_1c

    .line 231
    :cond_17
    const-string p0, "(not set)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 233
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
