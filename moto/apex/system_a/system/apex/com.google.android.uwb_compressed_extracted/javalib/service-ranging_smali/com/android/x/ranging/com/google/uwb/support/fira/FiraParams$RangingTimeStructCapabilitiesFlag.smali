.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

.field public static final enum HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

.field public static final enum HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;
    .registers 2

    .line 894
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    filled-new-array {v0, v1}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 895
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_INTERVAL_BASED_SCHEDULING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 896
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_BLOCK_BASED_SCHEDULING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 894
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 900
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 901
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;
    .registers 2

    .line 894
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;
    .registers 1

    .line 894
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 906
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->mValue:J

    return-wide v0
.end method
