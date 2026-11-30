.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_ADVERTISER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_DT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_DT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_OBSERVER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_UT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_UT_SYNCHRONIZATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

.field public static final enum HAS_UT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;
    .registers 11

    .line 851
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v3, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v4, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_SYNCHRONIZATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v5, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v6, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v7, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_ADVERTISER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v8, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_OBSERVER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v9, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v10, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    filled-new-array/range {v0 .. v10}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 852
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_CONTROLEE_INITIATOR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 853
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_CONTROLEE_RESPONDER_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 854
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x2

    const-wide/16 v2, 0x4

    const-string v4, "HAS_CONTROLLER_INITIATOR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 855
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x3

    const-wide/16 v2, 0x8

    const-string v4, "HAS_CONTROLLER_RESPONDER_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 856
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x4

    const-wide/16 v2, 0x10

    const-string v4, "HAS_UT_SYNCHRONIZATION_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_SYNCHRONIZATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 857
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x5

    const-wide/16 v2, 0x20

    const-string v4, "HAS_UT_ANCHOR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 858
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x6

    const-wide/16 v2, 0x40

    const-string v4, "HAS_UT_TAG_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 859
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/4 v1, 0x7

    const-wide/16 v2, 0x80

    const-string v4, "HAS_ADVERTISER_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_ADVERTISER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 860
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/16 v1, 0x8

    const-wide/16 v2, 0x100

    const-string v4, "HAS_OBSERVER_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_OBSERVER_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 861
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/16 v1, 0x9

    const-wide/16 v2, 0x200

    const-string v4, "HAS_DT_ANCHOR_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_ANCHOR_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 862
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const/16 v1, 0xa

    const-wide/16 v2, 0x400

    const-string v4, "HAS_DT_TAG_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_TAG_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 851
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 866
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 867
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;
    .registers 2

    .line 851
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;
    .registers 1

    .line 851
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 872
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->mValue:J

    return-wide v0
.end method
