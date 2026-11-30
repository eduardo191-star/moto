.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_ADS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_ALIRO_DS_TWR_DEFERRED_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_DATA_TRANSFER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_DS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_ESS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_OWR_AOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_OWR_DL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_OWR_UL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

.field public static final enum HAS_SS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;
    .registers 9

    .line 959
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_SS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_UL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_DL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v4, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_AOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v5, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ESS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v6, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ADS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v7, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DATA_TRANSFER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    sget-object v8, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ALIRO_DS_TWR_DEFERRED_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    filled-new-array/range {v0 .. v8}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 960
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_DS_TWR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 961
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_SS_TWR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_SS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 963
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_OWR_UL_TDOA_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_UL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 964
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_OWR_DL_TDOA_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_DL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 965
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x4

    const-wide/16 v2, 0x10

    const-string v4, "HAS_OWR_AOA_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_AOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 966
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x5

    const-wide/16 v2, 0x20

    const-string v4, "HAS_ESS_TWR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ESS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 967
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x6

    const-wide/16 v2, 0x40

    const-string v4, "HAS_ADS_TWR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ADS_TWR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 968
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/4 v1, 0x7

    const-wide/16 v2, 0x80

    const-string v4, "HAS_DATA_TRANSFER_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DATA_TRANSFER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 969
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const/16 v1, 0x8

    const-wide/16 v2, 0x100

    const-string v4, "HAS_ALIRO_DS_TWR_DEFERRED_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ALIRO_DS_TWR_DEFERRED_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 959
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 973
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 974
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;
    .registers 2

    .line 959
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;
    .registers 1

    .line 959
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 979
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->mValue:J

    return-wide v0
.end method
