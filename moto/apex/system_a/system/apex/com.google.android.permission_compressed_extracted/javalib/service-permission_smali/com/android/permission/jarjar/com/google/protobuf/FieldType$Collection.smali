.class final enum Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;
.super Ljava/lang/Enum;
.source "FieldType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/FieldType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Collection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

.field public static final enum MAP:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

.field public static final enum PACKED_VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

.field public static final enum SCALAR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

.field public static final enum VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;


# instance fields
.field private final isList:Z


# direct methods
.method private static synthetic $values()[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;
    .registers 4

    .line 304
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->SCALAR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    sget-object v1, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    sget-object v2, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->PACKED_VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    sget-object v3, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->MAP:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 305
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    const-string v1, "SCALAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->SCALAR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    .line 306
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    const-string v1, "VECTOR"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    .line 307
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    const-string v1, "PACKED_VECTOR"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v3}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->PACKED_VECTOR:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    .line 308
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    const-string v1, "MAP"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v3, v2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->MAP:Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    .line 304
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->$values()[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->$VALUES:[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .registers 4

    .line 312
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 313
    iput-boolean p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->isList:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;
    .registers 2

    .line 304
    const-class v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    return-object p0
.end method

.method public static values()[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;
    .registers 1

    .line 304
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->$VALUES:[Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    invoke-virtual {v0}, [Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/permission/jarjar/com/google/protobuf/FieldType$Collection;

    return-object v0
.end method
