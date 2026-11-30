.class public final enum Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;
.super Ljava/lang/Enum;
.source "GenericParams.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

.field public static final enum HAS_DIRECTIONAL_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

.field public static final enum HAS_OMNI_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;


# instance fields
.field private final mValue:J


# direct methods
.method private static synthetic $values()[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;
    .registers 2

    .line 40
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->HAS_OMNI_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->HAS_DIRECTIONAL_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    filled-new-array {v0, v1}, [Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 41
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "HAS_OMNI_MODE_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->HAS_OMNI_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    .line 42
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    const/4 v1, 0x1

    const-wide/16 v2, 0x2

    const-string v4, "HAS_DIRECTIONAL_MODE_SUPPORT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->HAS_DIRECTIONAL_MODE_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    .line 40
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->$values()[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    move-result-object v0

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->$VALUES:[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->mValue:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;
    .registers 2

    .line 40
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    return-object p0
.end method

.method public static values()[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;
    .registers 1

    .line 40
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->$VALUES:[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    invoke-virtual {v0}, [Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 52
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->mValue:J

    return-wide v0
.end method
