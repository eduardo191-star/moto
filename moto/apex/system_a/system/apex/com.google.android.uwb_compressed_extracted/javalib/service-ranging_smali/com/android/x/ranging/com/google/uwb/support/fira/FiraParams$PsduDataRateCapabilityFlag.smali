.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

.field public static final enum HAS_27M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

.field public static final enum HAS_31M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

.field public static final enum HAS_6M81_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

.field public static final enum HAS_7M80_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;
    .registers 4

    .line 1019
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_7M80_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_27M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_31M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 1020
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_6M81_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 1021
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_7M80_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_7M80_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 1022
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_27M2_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_27M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 1023
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_31M2_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_31M2_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 1019
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 1027
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1028
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;
    .registers 2

    .line 1019
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;
    .registers 1

    .line 1019
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 1033
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->mValue:J

    return-wide v0
.end method
