.class public final enum Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;
.super Ljava/lang/Enum;
.source "ConsoleConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

.field public static final enum OUTPUT_STDERR:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

.field public static final enum OUTPUT_STDOUT:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

.field public static final enum OUTPUT_UNSPECIFIED:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;
    .registers 3

    .line 50
    sget-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_UNSPECIFIED:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    sget-object v1, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDOUT:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    sget-object v2, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDERR:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 55
    new-instance v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    const-string v1, "OUTPUT_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_UNSPECIFIED:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    .line 59
    new-instance v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    const-string v1, "OUTPUT_STDOUT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDOUT:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    .line 63
    new-instance v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    const-string v1, "OUTPUT_STDERR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDERR:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    .line 50
    invoke-static {}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->$values()[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    move-result-object v0

    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->$VALUES:[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    .line 109
    new-instance v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output$1;

    invoke-direct {v0}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output$1;-><init>()V

    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 133
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 134
    iput p3, p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 99
    :cond_a
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDERR:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    return-object p0

    .line 98
    :cond_d
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_STDOUT:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    return-object p0

    .line 97
    :cond_10
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->OUTPUT_UNSPECIFIED:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 119
    sget-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output$OutputVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;
    .registers 2

    .line 50
    const-class v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;
    .registers 1

    .line 50
    sget-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->$VALUES:[Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    invoke-virtual {v0}, [Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;

    return-object v0
.end method
