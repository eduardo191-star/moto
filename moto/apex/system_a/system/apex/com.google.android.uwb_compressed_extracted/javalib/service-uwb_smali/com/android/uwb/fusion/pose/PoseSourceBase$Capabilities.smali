.class public final enum Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;
.super Ljava/lang/Enum;
.source "PoseSourceBase.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final ALL:Ljava/util/EnumSet;

.field public static final NONE:Ljava/util/EnumSet;

.field public static final enum PITCH:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final enum ROLL:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final ROTATION:Ljava/util/EnumSet;

.field public static final TRANSLATION:Ljava/util/EnumSet;

.field public static final enum UPRIGHT:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final UPRIGHT_ROTATION:Ljava/util/EnumSet;

.field public static final enum X:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final enum Y:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final enum YAW:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

.field public static final enum Z:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;


# direct methods
.method private static synthetic $values()[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;
    .registers 7

    .line 38
    sget-object v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->YAW:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v1, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->PITCH:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v2, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ROLL:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v3, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->X:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v4, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->Y:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v5, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->Z:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    sget-object v6, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->UPRIGHT:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    filled-new-array/range {v0 .. v6}, [Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 9

    .line 39
    new-instance v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v1, "YAW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->YAW:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    new-instance v1, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v2, "PITCH"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->PITCH:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    new-instance v2, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v3, "ROLL"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ROLL:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    new-instance v3, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v4, "X"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->X:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    new-instance v4, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v5, "Y"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->Y:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    new-instance v5, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v6, "Z"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->Z:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    .line 44
    new-instance v6, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    const-string v7, "UPRIGHT"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->UPRIGHT:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    .line 38
    invoke-static {}, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->$values()[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    move-result-object v7

    sput-object v7, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->$VALUES:[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    .line 46
    const-class v7, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    invoke-static {v7}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v8

    sput-object v8, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ALL:Ljava/util/EnumSet;

    .line 47
    invoke-static {v7}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v7

    sput-object v7, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->NONE:Ljava/util/EnumSet;

    .line 48
    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v7

    sput-object v7, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ROTATION:Ljava/util/EnumSet;

    .line 53
    invoke-static {v0, v1, v2, v6}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->UPRIGHT_ROTATION:Ljava/util/EnumSet;

    .line 58
    invoke-static {v3, v4, v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->TRANSLATION:Ljava/util/EnumSet;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;
    .registers 2

    .line 38
    const-class v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    return-object p0
.end method

.method public static values()[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;
    .registers 1

    .line 38
    sget-object v0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->$VALUES:[Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    invoke-virtual {v0}, [Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    return-object v0
.end method
