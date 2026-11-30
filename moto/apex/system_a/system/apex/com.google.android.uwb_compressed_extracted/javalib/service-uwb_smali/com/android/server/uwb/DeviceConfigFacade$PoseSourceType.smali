.class public final enum Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
.super Ljava/lang/Enum;
.source "DeviceConfigFacade.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field public static final enum DOUBLE_INTEGRATE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field public static final enum GYRO:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field public static final enum NONE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field public static final enum ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field public static final enum SIXDOF:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    .registers 5

    .line 42
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->NONE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    sget-object v2, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->GYRO:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    sget-object v3, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->SIXDOF:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    sget-object v4, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->DOUBLE_INTEGRATE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 43
    new-instance v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->NONE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 44
    new-instance v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    const-string v1, "ROTATION_VECTOR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 45
    new-instance v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    const-string v1, "GYRO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->GYRO:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 46
    new-instance v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    const-string v1, "SIXDOF"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->SIXDOF:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 47
    new-instance v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    const-string v1, "DOUBLE_INTEGRATE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->DOUBLE_INTEGRATE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 42
    invoke-static {}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->$values()[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->$VALUES:[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    .registers 2

    .line 42
    const-class v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    .registers 1

    .line 42
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->$VALUES:[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    return-object v0
.end method
