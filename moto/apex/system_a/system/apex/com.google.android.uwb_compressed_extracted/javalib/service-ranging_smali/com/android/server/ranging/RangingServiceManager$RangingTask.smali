.class public final enum Lcom/android/server/ranging/RangingServiceManager$RangingTask;
.super Ljava/lang/Enum;
.source "RangingServiceManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/RangingServiceManager$RangingTask;

.field public static final enum TASK_ADD_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

.field public static final enum TASK_RECONFIGURE_INTERVAL:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

.field public static final enum TASK_REMOVE_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

.field public static final enum TASK_START_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

.field public static final enum TASK_STOP_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;


# instance fields
.field private final mVal:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/RangingServiceManager$RangingTask;
    .registers 5

    .line 78
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_START_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    sget-object v1, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_STOP_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    sget-object v2, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_ADD_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    sget-object v3, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_REMOVE_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    sget-object v4, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_RECONFIGURE_INTERVAL:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 79
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    const-string v1, "TASK_START_RANGING"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_START_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    .line 80
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    const-string v1, "TASK_STOP_RANGING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_STOP_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    .line 81
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    const-string v1, "TASK_ADD_DEVICE"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_ADD_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    .line 82
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    const-string v1, "TASK_REMOVE_DEVICE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_REMOVE_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    .line 83
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    const-string v1, "TASK_RECONFIGURE_INTERVAL"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_RECONFIGURE_INTERVAL:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    .line 78
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->$values()[Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->$VALUES:[Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 87
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 88
    iput p3, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->mVal:I

    return-void
.end method

.method public static fromValue(I)Lcom/android/server/ranging/RangingServiceManager$RangingTask;
    .registers 6

    .line 96
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->values()[Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_14

    aget-object v3, v0, v2

    .line 97
    invoke-virtual {v3}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_11

    return-object v3

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 101
    :cond_14
    const-string v0, "Unknown task code: "

    invoke-static {v0, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/RangingServiceManager$RangingTask;
    .registers 2

    .line 78
    const-class v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/RangingServiceManager$RangingTask;
    .registers 1

    .line 78
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->$VALUES:[Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-virtual {v0}, [Lcom/android/server/ranging/RangingServiceManager$RangingTask;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 92
    iget p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->mVal:I

    return p0
.end method
