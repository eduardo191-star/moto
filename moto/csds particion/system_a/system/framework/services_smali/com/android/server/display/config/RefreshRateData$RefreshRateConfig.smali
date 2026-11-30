.class final enum Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
.super Ljava/lang/Enum;
.source "RefreshRateData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/config/RefreshRateData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RefreshRateConfig"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

.field public static final enum Default:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

.field public static final enum Lagos:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;


# instance fields
.field public final configPeakResId:I

.field public final configResId:I

.field public final product:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    .registers 2

    .line 124
    sget-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Lagos:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    sget-object v1, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Default:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    filled-new-array {v0, v1}, [Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 125
    new-instance v6, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    const v4, 0x10e0062

    const v5, 0x10e005c

    const-string v1, "Lagos"

    const/4 v2, 0x0

    const-string/jumbo v3, "lagos"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v6, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Lagos:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    .line 127
    new-instance v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    const v1, 0x10e005e

    const v2, 0x10e005b

    const-string v3, "Default"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Default:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    .line 124
    invoke-static {}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->$values()[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->$VALUES:[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .registers 11
    .param p3, "configResId"    # I
    .param p4, "configPeakResId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 141
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    .line 142
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .registers 6
    .param p3, "product"    # Ljava/lang/String;
    .param p4, "configResId"    # I
    .param p5, "configPeakResId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 134
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 135
    iput-object p3, p0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->product:Ljava/lang/String;

    .line 136
    iput p4, p0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->configResId:I

    .line 137
    iput p5, p0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->configPeakResId:I

    .line 138
    return-void
.end method

.method public static getDeviceConfig()Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    .registers 6

    .line 145
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Default:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    return-object v0

    .line 146
    :cond_7
    invoke-static {}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->values()[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1f

    aget-object v3, v0, v2

    .line 147
    .local v3, "rrc":Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    iget-object v5, v3, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->product:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    return-object v3

    .line 146
    .end local v3    # "rrc":Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 149
    :cond_1f
    sget-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->Default:Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 124
    const-class v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    return-object v0
.end method

.method public static values()[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    .registers 1

    .line 124
    sget-object v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->$VALUES:[Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    invoke-virtual {v0}, [Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    return-object v0
.end method
