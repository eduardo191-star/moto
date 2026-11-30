.class public final enum Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;
.super Ljava/lang/Enum;
.source "EtwConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

.field public static final enum CSWITCH:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

.field public static final enum DISPATCHER:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;
    .registers 2

    .line 75
    sget-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->CSWITCH:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    sget-object v1, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->DISPATCHER:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    filled-new-array {v0, v1}, [Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 80
    new-instance v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    const-string v1, "CSWITCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->CSWITCH:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    .line 84
    new-instance v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    const-string v1, "DISPATCHER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->DISPATCHER:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    .line 75
    invoke-static {}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->$values()[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    move-result-object v0

    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->$VALUES:[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    .line 125
    new-instance v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag$1;

    invoke-direct {v0}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag$1;-><init>()V

    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 149
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 150
    iput p3, p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;
    .registers 2

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 115
    :cond_7
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->DISPATCHER:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    return-object p0

    .line 114
    :cond_a
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->CSWITCH:Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 135
    sget-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag$KernelFlagVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;
    .registers 2

    .line 75
    const-class v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;
    .registers 1

    .line 75
    sget-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->$VALUES:[Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    invoke-virtual {v0}, [Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;

    return-object v0
.end method
