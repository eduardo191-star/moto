.class public final enum Lcom/android/server/healthconnect/proto/Kind;
.super Ljava/lang/Enum;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/healthconnect/proto/Kind;",
        ">;",
        "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/healthconnect/proto/Kind;

.field public static final enum KIND_COMPLEX_TYPE:Lcom/android/server/healthconnect/proto/Kind;

.field public static final enum KIND_PRIMITIVE_TYPE:Lcom/android/server/healthconnect/proto/Kind;

.field public static final enum KIND_RESOURCE:Lcom/android/server/healthconnect/proto/Kind;

.field public static final enum KIND_UNSPECIFIED:Lcom/android/server/healthconnect/proto/Kind;

.field public static final enum UNRECOGNIZED:Lcom/android/server/healthconnect/proto/Kind;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/Kind;

    .line 2
    .line 3
    const-string v1, "KIND_UNSPECIFIED"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/healthconnect/proto/Kind;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/android/server/healthconnect/proto/Kind;->KIND_UNSPECIFIED:Lcom/android/server/healthconnect/proto/Kind;

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/healthconnect/proto/Kind;

    .line 12
    .line 13
    const-string v2, "KIND_RESOURCE"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lcom/android/server/healthconnect/proto/Kind;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/android/server/healthconnect/proto/Kind;->KIND_RESOURCE:Lcom/android/server/healthconnect/proto/Kind;

    .line 20
    .line 21
    new-instance v2, Lcom/android/server/healthconnect/proto/Kind;

    .line 22
    .line 23
    const-string v3, "KIND_PRIMITIVE_TYPE"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Lcom/android/server/healthconnect/proto/Kind;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lcom/android/server/healthconnect/proto/Kind;->KIND_PRIMITIVE_TYPE:Lcom/android/server/healthconnect/proto/Kind;

    .line 30
    .line 31
    new-instance v3, Lcom/android/server/healthconnect/proto/Kind;

    .line 32
    .line 33
    const-string v4, "KIND_COMPLEX_TYPE"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5, v5}, Lcom/android/server/healthconnect/proto/Kind;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lcom/android/server/healthconnect/proto/Kind;->KIND_COMPLEX_TYPE:Lcom/android/server/healthconnect/proto/Kind;

    .line 40
    .line 41
    new-instance v4, Lcom/android/server/healthconnect/proto/Kind;

    .line 42
    .line 43
    const/4 v5, 0x4

    .line 44
    const/4 v6, -0x1

    .line 45
    const-string v7, "UNRECOGNIZED"

    .line 46
    .line 47
    invoke-direct {v4, v7, v5, v6}, Lcom/android/server/healthconnect/proto/Kind;-><init>(Ljava/lang/String;II)V

    .line 48
    .line 49
    .line 50
    sput-object v4, Lcom/android/server/healthconnect/proto/Kind;->UNRECOGNIZED:Lcom/android/server/healthconnect/proto/Kind;

    .line 51
    .line 52
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/healthconnect/proto/Kind;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    sput-object v0, Lcom/android/server/healthconnect/proto/Kind;->$VALUES:[Lcom/android/server/healthconnect/proto/Kind;

    .line 57
    .line 58
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/healthconnect/proto/Kind;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/healthconnect/proto/Kind;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/proto/Kind;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/Kind;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/healthconnect/proto/Kind;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/Kind;->$VALUES:[Lcom/android/server/healthconnect/proto/Kind;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/healthconnect/proto/Kind;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/healthconnect/proto/Kind;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/Kind;->UNRECOGNIZED:Lcom/android/server/healthconnect/proto/Kind;

    .line 2
    .line 3
    if-eq p0, v0, :cond_7

    .line 4
    .line 5
    iget p0, p0, Lcom/android/server/healthconnect/proto/Kind;->value:I

    .line 6
    .line 7
    return p0

    .line 8
    :cond_7
    const-string p0, "Can\'t get the number of an unknown enum value."

    .line 9
    .line 10
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return p0
.end method
