.class public final enum Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;
.super Ljava/lang/Enum;
.source "RadarParams.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

.field public static final enum HAS_RADAR_SWEEP_SAMPLES_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;
    .registers 1

    .line 153
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->HAS_RADAR_SWEEP_SAMPLES_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    filled-new-array {v0}, [Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 154
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_RADAR_SWEEP_SAMPLES_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->HAS_RADAR_SWEEP_SAMPLES_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    .line 153
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->$values()[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->$VALUES:[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 158
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 159
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;
    .registers 2

    .line 153
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;
    .registers 1

    .line 153
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->$VALUES:[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 164
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->mValue:J

    return-wide v0
.end method
