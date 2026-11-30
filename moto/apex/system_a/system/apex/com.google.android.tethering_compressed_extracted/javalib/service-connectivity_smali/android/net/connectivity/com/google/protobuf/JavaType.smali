.class public final enum Landroid/net/connectivity/com/google/protobuf/JavaType;
.super Ljava/lang/Enum;
.source "JavaType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/google/protobuf/JavaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum BOOLEAN:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum DOUBLE:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum ENUM:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum FLOAT:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum INT:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum LONG:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum MESSAGE:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

.field public static final enum VOID:Landroid/net/connectivity/com/google/protobuf/JavaType;


# instance fields
.field private final boxedType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final defaultDefault:Ljava/lang/Object;

.field private final type:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/google/protobuf/JavaType;
    .registers 10

    .line 11
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/JavaType;->VOID:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v1, Landroid/net/connectivity/com/google/protobuf/JavaType;->INT:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v2, Landroid/net/connectivity/com/google/protobuf/JavaType;->LONG:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v3, Landroid/net/connectivity/com/google/protobuf/JavaType;->FLOAT:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v4, Landroid/net/connectivity/com/google/protobuf/JavaType;->DOUBLE:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v5, Landroid/net/connectivity/com/google/protobuf/JavaType;->BOOLEAN:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v6, Landroid/net/connectivity/com/google/protobuf/JavaType;->STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v7, Landroid/net/connectivity/com/google/protobuf/JavaType;->BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v8, Landroid/net/connectivity/com/google/protobuf/JavaType;->ENUM:Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v9, Landroid/net/connectivity/com/google/protobuf/JavaType;->MESSAGE:Landroid/net/connectivity/com/google/protobuf/JavaType;

    filled-new-array/range {v0 .. v9}, [Landroid/net/connectivity/com/google/protobuf/JavaType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 16

    .line 13
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/JavaType;

    const-class v3, Ljava/lang/Void;

    const-class v4, Ljava/lang/Void;

    const/4 v5, 0x0

    const-string v1, "VOID"

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/JavaType;->VOID:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 14
    new-instance v1, Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v2, "INT"

    const/4 v3, 0x1

    const-class v5, Ljava/lang/Integer;

    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v1, Landroid/net/connectivity/com/google/protobuf/JavaType;->INT:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 15
    new-instance v5, Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-string v6, "LONG"

    const/4 v7, 0x2

    const-class v9, Ljava/lang/Long;

    invoke-direct/range {v5 .. v10}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v5, Landroid/net/connectivity/com/google/protobuf/JavaType;->LONG:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 16
    new-instance v6, Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const-string v7, "FLOAT"

    const/4 v8, 0x3

    const-class v10, Ljava/lang/Float;

    invoke-direct/range {v6 .. v11}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v6, Landroid/net/connectivity/com/google/protobuf/JavaType;->FLOAT:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 17
    new-instance v7, Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v10, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    const-string v8, "DOUBLE"

    const/4 v9, 0x4

    const-class v11, Ljava/lang/Double;

    invoke-direct/range {v7 .. v12}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v7, Landroid/net/connectivity/com/google/protobuf/JavaType;->DOUBLE:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 18
    new-instance v8, Landroid/net/connectivity/com/google/protobuf/JavaType;

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v12, Ljava/lang/Boolean;

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v9, "BOOLEAN"

    const/4 v10, 0x5

    invoke-direct/range {v8 .. v13}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v8, Landroid/net/connectivity/com/google/protobuf/JavaType;->BOOLEAN:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 19
    new-instance v9, Landroid/net/connectivity/com/google/protobuf/JavaType;

    const-class v13, Ljava/lang/String;

    const-string v14, ""

    const-string v10, "STRING"

    const/4 v11, 0x6

    const-class v12, Ljava/lang/String;

    invoke-direct/range {v9 .. v14}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v9, Landroid/net/connectivity/com/google/protobuf/JavaType;->STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 20
    new-instance v10, Landroid/net/connectivity/com/google/protobuf/JavaType;

    const-class v13, Landroid/net/connectivity/com/google/protobuf/ByteString;

    const-class v14, Landroid/net/connectivity/com/google/protobuf/ByteString;

    sget-object v15, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    const-string v11, "BYTE_STRING"

    const/4 v12, 0x7

    invoke-direct/range {v10 .. v15}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v10, Landroid/net/connectivity/com/google/protobuf/JavaType;->BYTE_STRING:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 21
    new-instance v2, Landroid/net/connectivity/com/google/protobuf/JavaType;

    const-class v6, Ljava/lang/Integer;

    const/4 v7, 0x0

    const-string v3, "ENUM"

    move-object v5, v4

    const/16 v4, 0x8

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v2, Landroid/net/connectivity/com/google/protobuf/JavaType;->ENUM:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 22
    new-instance v3, Landroid/net/connectivity/com/google/protobuf/JavaType;

    const-class v7, Ljava/lang/Object;

    const/4 v8, 0x0

    const-string v4, "MESSAGE"

    const/16 v5, 0x9

    const-class v6, Ljava/lang/Object;

    invoke-direct/range {v3 .. v8}, Landroid/net/connectivity/com/google/protobuf/JavaType;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V

    sput-object v3, Landroid/net/connectivity/com/google/protobuf/JavaType;->MESSAGE:Landroid/net/connectivity/com/google/protobuf/JavaType;

    .line 11
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/JavaType;->$values()[Landroid/net/connectivity/com/google/protobuf/JavaType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/JavaType;->$VALUES:[Landroid/net/connectivity/com/google/protobuf/JavaType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)V
    .registers 6

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput-object p3, p0, Landroid/net/connectivity/com/google/protobuf/JavaType;->type:Ljava/lang/Class;

    .line 30
    iput-object p4, p0, Landroid/net/connectivity/com/google/protobuf/JavaType;->boxedType:Ljava/lang/Class;

    .line 31
    iput-object p5, p0, Landroid/net/connectivity/com/google/protobuf/JavaType;->defaultDefault:Ljava/lang/Object;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/google/protobuf/JavaType;
    .registers 2

    .line 11
    const-class v0, Landroid/net/connectivity/com/google/protobuf/JavaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/JavaType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/google/protobuf/JavaType;
    .registers 1

    .line 11
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/JavaType;->$VALUES:[Landroid/net/connectivity/com/google/protobuf/JavaType;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/google/protobuf/JavaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/google/protobuf/JavaType;

    return-object v0
.end method


# virtual methods
.method public getBoxedType()Ljava/lang/Class;
    .registers 1

    .line 46
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/JavaType;->boxedType:Ljava/lang/Class;

    return-object p0
.end method
