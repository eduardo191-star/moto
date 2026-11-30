.class public final enum Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;
.super Ljava/lang/Enum;
.source "ProtoSyntax.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

.field public static final enum EDITIONS:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

.field public static final enum PROTO2:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

.field public static final enum PROTO3:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;
    .registers 3

    .line 11
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    sget-object v1, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO3:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    sget-object v2, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->EDITIONS:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 13
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    const-string v1, "PROTO2"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    .line 14
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    const-string v1, "PROTO3"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO3:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    .line 15
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    const-string v1, "EDITIONS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->EDITIONS:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    .line 11
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->$values()[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->$VALUES:[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;
    .registers 2

    .line 11
    const-class v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;
    .registers 1

    .line 11
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->$VALUES:[Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    return-object v0
.end method
