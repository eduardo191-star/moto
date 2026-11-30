.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

.field public static final enum HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

.field public static final enum HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

.field public static final enum HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;
    .registers 3

    .line 983
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    filled-new-array {v0, v1, v2}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 984
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_SP0_RFRAME_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 985
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_SP1_RFRAME_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 986
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x8

    const-string v4, "HAS_SP3_RFRAME_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 983
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 990
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 991
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;
    .registers 2

    .line 983
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;
    .registers 1

    .line 983
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 996
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->mValue:J

    return-wide v0
.end method
