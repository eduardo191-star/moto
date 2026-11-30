.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_DISABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

.field public static final enum HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;
    .registers 8

    .line 1106
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_DISABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v4, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v5, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v6, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    sget-object v7, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    filled-new-array/range {v0 .. v7}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 1107
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_DISABLE"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_DISABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1108
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1109
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_LEVEL_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1111
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_LEVEL_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1113
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x4

    const-wide/16 v2, 0x10

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_LEVEL_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_LEVEL_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1115
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x5

    const-wide/16 v2, 0x20

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_EDGE_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1117
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x6

    const-wide/16 v2, 0x40

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_EDGE_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1119
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    const/4 v1, 0x7

    const-wide/16 v2, 0x80

    const-string v4, "HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_EDGE_TRIG"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_EDGE_TRIG:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 1106
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 1126
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1127
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;
    .registers 2

    .line 1106
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;
    .registers 1

    .line 1106
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 1132
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->mValue:J

    return-wide v0
.end method
