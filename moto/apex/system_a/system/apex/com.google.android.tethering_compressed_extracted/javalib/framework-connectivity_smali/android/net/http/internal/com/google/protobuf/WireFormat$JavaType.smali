.class public final enum Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
.super Ljava/lang/Enum;
.source "WireFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/WireFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JavaType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist BOOLEAN:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist BYTE_STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field public static final enum blacklist STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;


# instance fields
.field private final blacklist defaultDefault:Ljava/lang/Object;


# direct methods
.method private static synthetic blacklist $values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
    .registers 9

    .line 61
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BOOLEAN:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v5, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BYTE_STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v7, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    sget-object v8, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    filled-new-array/range {v0 .. v8}, [Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    .line 62
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "INT"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 63
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "LONG"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 64
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "FLOAT"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 65
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "DOUBLE"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 66
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v2, 0x4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "BOOLEAN"

    invoke-direct {v0, v3, v2, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BOOLEAN:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 67
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x5

    const-string v2, ""

    const-string v3, "STRING"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 68
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v1, 0x6

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    const-string v3, "BYTE_STRING"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BYTE_STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 69
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v1, "ENUM"

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 70
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v1, "MESSAGE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;-><init>(Ljava/lang/String;ILjava/lang/Object;)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 61
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->$values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;ILjava/lang/Object;)V
    .registers 4
    .param p3, "defaultDefault"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 73
    iput-object p3, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->defaultDefault:Ljava/lang/Object;

    .line 74
    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 61
    const-class v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    return-object v0
.end method

.method public static blacklist values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
    .registers 1

    .line 61
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    invoke-virtual {v0}, [Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    return-object v0
.end method


# virtual methods
.method blacklist getDefaultDefault()Ljava/lang/Object;
    .registers 2

    .line 78
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->defaultDefault:Ljava/lang/Object;

    return-object v0
.end method
