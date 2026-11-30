.class public final enum Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;
.super Ljava/lang/Enum;
.source "SurfaceflingerLayersConfig.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field public static final enum MODE_ACTIVE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field public static final enum MODE_DUMP:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field public static final enum MODE_GENERATED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field public static final enum MODE_GENERATED_BUGREPORT_ONLY:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field public static final enum MODE_UNSPECIFIED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;
    .registers 5

    .line 61
    sget-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_UNSPECIFIED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    sget-object v1, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_ACTIVE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    sget-object v2, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    sget-object v3, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_DUMP:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    sget-object v4, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED_BUGREPORT_ONLY:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    filled-new-array {v0, v1, v2, v3, v4}, [Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 66
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    const-string v1, "MODE_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_UNSPECIFIED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 75
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    const-string v1, "MODE_ACTIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_ACTIVE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 85
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    const-string v1, "MODE_GENERATED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 93
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    const-string v1, "MODE_DUMP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_DUMP:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 103
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    const-string v1, "MODE_GENERATED_BUGREPORT_ONLY"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED_BUGREPORT_ONLY:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 61
    invoke-static {}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->$values()[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    move-result-object v0

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->$VALUES:[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    .line 180
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode$1;

    invoke-direct {v0}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode$1;-><init>()V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 204
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 205
    iput p3, p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;
    .registers 2

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_19

    const/4 v0, 0x2

    if-eq p0, v0, :cond_16

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    const/4 v0, 0x4

    if-eq p0, v0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 170
    :cond_10
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED_BUGREPORT_ONLY:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0

    .line 169
    :cond_13
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_DUMP:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0

    .line 168
    :cond_16
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_GENERATED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0

    .line 167
    :cond_19
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_ACTIVE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0

    .line 166
    :cond_1c
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->MODE_UNSPECIFIED:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 190
    sget-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode$ModeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;
    .registers 2

    .line 61
    const-class v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;
    .registers 1

    .line 61
    sget-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->$VALUES:[Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    invoke-virtual {v0}, [Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;

    return-object v0
.end method
