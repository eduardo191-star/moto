.class public enum Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
.super Ljava/lang/Enum;
.source "WireFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/WireFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4009
    name = "FieldType"
.end annotation

.annotation system Ldalvik/annotation/PermittedSubclasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$1;,
        Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$2;,
        Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$3;,
        Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$4;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist BOOL:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist BYTES:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist FIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist FIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist INT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist INT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist SFIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist SFIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist SINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist SINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist UINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

.field public static final enum blacklist UINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;


# instance fields
.field private final blacklist javaType:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

.field private final blacklist wireType:I


# direct methods
.method private static synthetic blacklist $values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .registers 19

    .line 88
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->INT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->UINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v5, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->INT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v7, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v8, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->BOOL:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v9, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v10, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v11, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v12, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->BYTES:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v13, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->UINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v14, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v15, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SFIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v16, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SFIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v17, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v18, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    filled-new-array/range {v1 .. v18}, [Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 16

    .line 89
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v2, "DOUBLE"

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v1, v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->DOUBLE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 90
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v2, "FLOAT"

    const/4 v5, 0x5

    invoke-direct {v0, v2, v4, v1, v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FLOAT:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 91
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x2

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "INT64"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->INT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 92
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x3

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "UINT64"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->UINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 93
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x4

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "INT32"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->INT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 94
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const-string v1, "FIXED64"

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    invoke-direct {v0, v1, v5, v2, v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 95
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x6

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "FIXED32"

    invoke-direct {v0, v6, v1, v2, v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->FIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 96
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x7

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BOOLEAN:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "BOOL"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->BOOL:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 97
    new-instance v7, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$1;

    sget-object v10, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const-string v8, "STRING"

    const/16 v9, 0x8

    invoke-direct/range {v7 .. v12}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$1;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;ILandroid/net/http/internal/com/google/protobuf/WireFormat-IA;)V

    sput-object v7, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 103
    new-instance v8, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$2;

    sget-object v11, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v12, 0x3

    const/4 v13, 0x0

    const-string v9, "GROUP"

    const/16 v10, 0x9

    invoke-direct/range {v8 .. v13}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$2;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;ILandroid/net/http/internal/com/google/protobuf/WireFormat-IA;)V

    sput-object v8, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 109
    new-instance v9, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$3;

    sget-object v12, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v13, 0x2

    const/4 v14, 0x0

    const-string v10, "MESSAGE"

    const/16 v11, 0xa

    invoke-direct/range {v9 .. v14}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$3;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;ILandroid/net/http/internal/com/google/protobuf/WireFormat-IA;)V

    sput-object v9, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 115
    new-instance v10, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$4;

    sget-object v13, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->BYTE_STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const/4 v14, 0x2

    const/4 v15, 0x0

    const-string v11, "BYTES"

    const/16 v12, 0xb

    invoke-direct/range {v10 .. v15}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType$4;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;ILandroid/net/http/internal/com/google/protobuf/WireFormat-IA;)V

    sput-object v10, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->BYTES:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 121
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0xc

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "UINT32"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->UINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 122
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0xd

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "ENUM"

    invoke-direct {v0, v6, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 123
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0xe

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v6, "SFIXED32"

    invoke-direct {v0, v6, v1, v2, v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SFIXED32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 124
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0xf

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v5, "SFIXED64"

    invoke-direct {v0, v5, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SFIXED64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 125
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0x10

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->INT:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v4, "SINT32"

    invoke-direct {v0, v4, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SINT32:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 126
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/16 v1, 0x11

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->LONG:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    const-string v4, "SINT64"

    invoke-direct {v0, v4, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->SINT64:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 88
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->$values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V
    .registers 5
    .param p3, "javaType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
    .param p4, "wireType"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;",
            "I)V"
        }
    .end annotation

    .line 128
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 129
    iput-object p3, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->javaType:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    .line 130
    iput p4, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->wireType:I

    .line 131
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;ILandroid/net/http/internal/com/google/protobuf/WireFormat-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;-><init>(Ljava/lang/String;ILandroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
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

    .line 88
    const-class v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    return-object v0
.end method

.method public static blacklist values()[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .registers 1

    .line 88
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v0}, [Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    return-object v0
.end method


# virtual methods
.method public blacklist getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;
    .registers 2

    .line 137
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->javaType:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    return-object v0
.end method

.method public blacklist getWireType()I
    .registers 2

    .line 141
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->wireType:I

    return v0
.end method

.method public blacklist isPackable()Z
    .registers 2

    .line 145
    const/4 v0, 0x1

    return v0
.end method
