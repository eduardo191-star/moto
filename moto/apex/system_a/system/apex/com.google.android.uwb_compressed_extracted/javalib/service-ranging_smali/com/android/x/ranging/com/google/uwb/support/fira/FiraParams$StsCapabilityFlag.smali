.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

.field public static final enum HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

.field public static final enum HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

.field public static final enum HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

.field public static final enum HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

.field public static final enum HAS_STATIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;
    .registers 5

    .line 1000
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    sget-object v4, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 1001
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_STATIC_STS_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 1002
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_DYNAMIC_STS_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 1003
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 1004
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_PROVISIONED_STS_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 1005
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const/4 v1, 0x4

    const-wide/16 v2, 0x10

    const-string v4, "HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 1000
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 1009
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1010
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;
    .registers 2

    .line 1000
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;
    .registers 1

    .line 1000
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 1015
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->mValue:J

    return-wide v0
.end method
