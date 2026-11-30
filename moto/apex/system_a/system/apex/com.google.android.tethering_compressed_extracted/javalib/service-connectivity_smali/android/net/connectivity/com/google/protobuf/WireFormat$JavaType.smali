.class public final enum Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;
.super Ljava/lang/Enum;
.source "WireFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/google/protobuf/WireFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JavaType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum BOOLEAN:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum DOUBLE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum ENUM:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum FLOAT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum INT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum LONG:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum MESSAGE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

.field public static final enum STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;


# instance fields
.field private final defaultDefault:Ljava/lang/Object;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;
    .registers 9

    .line 59
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v1, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v2, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->FLOAT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v3, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->DOUBLE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v4, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->BOOLEAN:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v5, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v6, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v7, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->ENUM:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    sget-object v8, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    filled-new-array/range {v0 .. v8}, [Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 60
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "INT"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 61
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "LONG"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 62
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "FLOAT"

    const/4 v3, 0x2

    invoke-direct {v0, v2, v3, v1}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->FLOAT:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 63
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "DOUBLE"

    const/4 v3, 0x3

    invoke-direct {v0, v2, v3, v1}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->DOUBLE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 64
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x4

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v3, "BOOLEAN"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->BOOLEAN:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 65
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x5

    const-string v2, ""

    const-string v3, "STRING"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 66
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x6

    sget-object v2, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    const-string v3, "BYTE_STRING"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 67
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const-string v1, "ENUM"

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->ENUM:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 68
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    const-string v1, "MESSAGE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    .line 59
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->$values()[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->$VALUES:[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Object;)V
    .registers 4

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 71
    iput-object p3, p0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->defaultDefault:Ljava/lang/Object;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;
    .registers 2

    .line 59
    const-class v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;
    .registers 1

    .line 59
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->$VALUES:[Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/google/protobuf/WireFormat$JavaType;

    return-object v0
.end method
