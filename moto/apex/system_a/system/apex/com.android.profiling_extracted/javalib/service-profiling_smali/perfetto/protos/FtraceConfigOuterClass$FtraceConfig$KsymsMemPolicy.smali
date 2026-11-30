.class public final enum Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;
.super Ljava/lang/Enum;
.source "FtraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

.field public static final enum KSYMS_CLEANUP_ON_STOP:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

.field public static final enum KSYMS_RETAIN:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

.field public static final enum KSYMS_UNSPECIFIED:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;
    .registers 3

    .line 800
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_UNSPECIFIED:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    sget-object v1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_CLEANUP_ON_STOP:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    sget-object v2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_RETAIN:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 805
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    const-string v1, "KSYMS_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_UNSPECIFIED:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    .line 809
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    const-string v1, "KSYMS_CLEANUP_ON_STOP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_CLEANUP_ON_STOP:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    .line 813
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    const-string v1, "KSYMS_RETAIN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_RETAIN:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    .line 800
    invoke-static {}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->$values()[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    move-result-object v0

    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->$VALUES:[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    .line 859
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy$1;

    invoke-direct {v0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy$1;-><init>()V

    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 883
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 884
    iput p3, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 849
    :cond_a
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_RETAIN:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    return-object p0

    .line 848
    :cond_d
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_CLEANUP_ON_STOP:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    return-object p0

    .line 847
    :cond_10
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->KSYMS_UNSPECIFIED:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 869
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy$KsymsMemPolicyVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;
    .registers 2

    .line 800
    const-class v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;
    .registers 1

    .line 800
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->$VALUES:[Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    invoke-virtual {v0}, [Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;

    return-object v0
.end method
