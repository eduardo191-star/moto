.class public final enum Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;
.super Ljava/lang/Enum;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_ATRACE_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_ATRACE_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_ATRACE_REPEATED_SEARCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field public static final enum SFP_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;
    .registers 6

    .line 9896
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    sget-object v3, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    sget-object v4, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    sget-object v5, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_REPEATED_SEARCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    filled-new-array/range {v0 .. v5}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 9901
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9913
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_MATCH_REDACT_GROUPS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9925
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_ATRACE_MATCH_REDACT_GROUPS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9936
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_MATCH_BREAK"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9948
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_ATRACE_MATCH_BREAK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9974
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    const-string v1, "SFP_ATRACE_REPEATED_SEARCH_REDACT_GROUPS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_REPEATED_SEARCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 9896
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->$values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    move-result-object v0

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    .line 10088
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy$1;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy$1;-><init>()V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 10112
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 10113
    iput p3, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;
    .registers 2

    if-eqz p0, :cond_22

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1f

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_19

    const/4 v0, 0x4

    if-eq p0, v0, :cond_16

    const/4 v0, 0x5

    if-eq p0, v0, :cond_13

    const/4 p0, 0x0

    return-object p0

    .line 10078
    :cond_13
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_REPEATED_SEARCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0

    .line 10077
    :cond_16
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0

    .line 10076
    :cond_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_BREAK:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0

    .line 10075
    :cond_1c
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_ATRACE_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0

    .line 10074
    :cond_1f
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_MATCH_REDACT_GROUPS:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0

    .line 10073
    :cond_22
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->SFP_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 10098
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy$StringFilterPolicyVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;
    .registers 2

    .line 9896
    const-class v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;
    .registers 1

    .line 9896
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    invoke-virtual {v0}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;

    return-object v0
.end method
