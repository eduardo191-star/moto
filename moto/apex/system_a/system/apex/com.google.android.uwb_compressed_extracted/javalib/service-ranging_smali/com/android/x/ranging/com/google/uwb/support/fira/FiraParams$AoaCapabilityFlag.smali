.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

.field public static final enum HAS_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

.field public static final enum HAS_ELEVATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

.field public static final enum HAS_FOM_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

.field public static final enum HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

.field public static final enum HAS_INTERLEAVING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;
    .registers 5

    .line 832
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    sget-object v4, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_INTERLEAVING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 833
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_AZIMUTH_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 834
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_ELEVATION_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 835
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_FOM_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 836
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_FULL_AZIMUTH_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 837
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    const/4 v1, 0x4

    const-wide/16 v2, 0x10

    const-string v4, "HAS_INTERLEAVING_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_INTERLEAVING_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 832
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 841
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 842
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;
    .registers 2

    .line 832
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;
    .registers 1

    .line 832
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 847
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->mValue:J

    return-wide v0
.end method
