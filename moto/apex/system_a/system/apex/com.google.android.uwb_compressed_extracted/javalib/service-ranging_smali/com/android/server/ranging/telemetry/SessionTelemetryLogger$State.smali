.class final enum Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;
.super Ljava/lang/Enum;
.source "SessionTelemetryLogger.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

.field public static final enum OOB:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

.field public static final enum RANGING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

.field public static final enum STARTING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;
    .registers 3

    .line 181
    sget-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->OOB:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    sget-object v1, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->STARTING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    sget-object v2, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->RANGING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 182
    new-instance v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    const-string v1, "OOB"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->OOB:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    .line 183
    new-instance v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    const-string v1, "STARTING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->STARTING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    .line 184
    new-instance v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    const-string v1, "RANGING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->RANGING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    .line 181
    invoke-static {}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->$values()[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->$VALUES:[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 188
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 189
    iput p3, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->mValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;
    .registers 2

    .line 181
    const-class v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;
    .registers 1

    .line 181
    sget-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->$VALUES:[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    return-object v0
.end method


# virtual methods
.method public final toInt()I
    .registers 1

    .line 193
    iget p0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->mValue:I

    return p0
.end method
