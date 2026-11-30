.class final enum Lcom/android/server/wifi/AfcLocation$HeightType;
.super Ljava/lang/Enum;
.source "AfcLocation.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/AfcLocation$HeightType;

.field public static final enum AGL:Lcom/android/server/wifi/AfcLocation$HeightType;

.field public static final enum AMSL:Lcom/android/server/wifi/AfcLocation$HeightType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/AfcLocation$HeightType;
    .registers 2

    .line 32
    sget-object v0, Lcom/android/server/wifi/AfcLocation$HeightType;->AGL:Lcom/android/server/wifi/AfcLocation$HeightType;

    sget-object v1, Lcom/android/server/wifi/AfcLocation$HeightType;->AMSL:Lcom/android/server/wifi/AfcLocation$HeightType;

    filled-new-array {v0, v1}, [Lcom/android/server/wifi/AfcLocation$HeightType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 33
    new-instance v0, Lcom/android/server/wifi/AfcLocation$HeightType;

    const-string v1, "AGL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocation$HeightType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocation$HeightType;->AGL:Lcom/android/server/wifi/AfcLocation$HeightType;

    .line 34
    new-instance v0, Lcom/android/server/wifi/AfcLocation$HeightType;

    const-string v1, "AMSL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocation$HeightType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocation$HeightType;->AMSL:Lcom/android/server/wifi/AfcLocation$HeightType;

    .line 32
    invoke-static {}, Lcom/android/server/wifi/AfcLocation$HeightType;->$values()[Lcom/android/server/wifi/AfcLocation$HeightType;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/AfcLocation$HeightType;->$VALUES:[Lcom/android/server/wifi/AfcLocation$HeightType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/AfcLocation$HeightType;
    .registers 2

    .line 32
    const-class v0, Lcom/android/server/wifi/AfcLocation$HeightType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/AfcLocation$HeightType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/AfcLocation$HeightType;
    .registers 1

    .line 32
    sget-object v0, Lcom/android/server/wifi/AfcLocation$HeightType;->$VALUES:[Lcom/android/server/wifi/AfcLocation$HeightType;

    invoke-virtual {v0}, [Lcom/android/server/wifi/AfcLocation$HeightType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/AfcLocation$HeightType;

    return-object v0
.end method
