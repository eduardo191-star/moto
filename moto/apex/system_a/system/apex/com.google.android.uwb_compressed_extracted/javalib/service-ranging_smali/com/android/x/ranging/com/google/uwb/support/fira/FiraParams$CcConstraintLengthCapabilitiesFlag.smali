.class public final enum Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;
.super Ljava/lang/Enum;
.source "FiraParams.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

.field public static final enum HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

.field public static final enum HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;
    .registers 2

    .line 927
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    filled-new-array {v0, v1}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 928
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_CONSTRAINT_LENGTH_3_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 929
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_CONSTRAINT_LENGTH_7_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 927
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->$values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 933
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 934
    iput-wide p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;
    .registers 2

    .line 927
    const-class v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;
    .registers 1

    .line 927
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->$VALUES:[Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-virtual {v0}, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 939
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->mValue:J

    return-wide v0
.end method
