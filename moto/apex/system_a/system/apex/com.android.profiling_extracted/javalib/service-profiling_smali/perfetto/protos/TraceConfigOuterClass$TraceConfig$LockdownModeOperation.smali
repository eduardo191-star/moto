.class public final enum Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;
.super Ljava/lang/Enum;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

.field public static final enum LOCKDOWN_CLEAR:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

.field public static final enum LOCKDOWN_SET:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

.field public static final enum LOCKDOWN_UNCHANGED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;
    .registers 3

    .line 815
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_UNCHANGED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_CLEAR:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_SET:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 820
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    const-string v1, "LOCKDOWN_UNCHANGED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_UNCHANGED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    .line 824
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    const-string v1, "LOCKDOWN_CLEAR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_CLEAR:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    .line 828
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    const-string v1, "LOCKDOWN_SET"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_SET:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    .line 815
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->$values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    move-result-object v0

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    .line 874
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation$1;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation$1;-><init>()V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 898
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 899
    iput p3, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 864
    :cond_a
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_SET:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    return-object p0

    .line 863
    :cond_d
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_CLEAR:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    return-object p0

    .line 862
    :cond_10
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->LOCKDOWN_UNCHANGED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 884
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation$LockdownModeOperationVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;
    .registers 2

    .line 815
    const-class v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;
    .registers 1

    .line 815
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    invoke-virtual {v0}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;

    return-object v0
.end method
