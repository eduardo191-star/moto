.class public final enum Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;
.super Ljava/lang/Enum;
.source "ProtologConfig.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

.field public static final enum DEFAULT:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

.field public static final enum ENABLE_ALL:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;
    .registers 2

    .line 83
    sget-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->DEFAULT:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    sget-object v1, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->ENABLE_ALL:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    filled-new-array {v0, v1}, [Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 93
    new-instance v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->DEFAULT:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    .line 102
    new-instance v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    const-string v1, "ENABLE_ALL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->ENABLE_ALL:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    .line 83
    invoke-static {}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->$values()[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    move-result-object v0

    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->$VALUES:[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    .line 153
    new-instance v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode$1;

    invoke-direct {v0}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode$1;-><init>()V

    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 177
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 178
    iput p3, p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;
    .registers 2

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 143
    :cond_7
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->ENABLE_ALL:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    return-object p0

    .line 142
    :cond_a
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->DEFAULT:Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 163
    sget-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode$TracingModeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;
    .registers 2

    .line 83
    const-class v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;
    .registers 1

    .line 83
    sget-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->$VALUES:[Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    invoke-virtual {v0}, [Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;

    return-object v0
.end method
