.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

.field public static final enum HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

.field public static final enum HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

.field public static final enum HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;
    .registers 3

    .line 910
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    filled-new-array {v0, v1, v2}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 911
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_CONTENTION_BASED_RANGING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 912
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_TIME_SCHEDULED_RANGING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 913
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_HYBRID_SCHEDULED_RANGING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 910
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 917
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 918
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;
    .registers 2

    .line 910
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;
    .registers 1

    .line 910
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 923
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->mValue:J

    return-wide v0
.end method
