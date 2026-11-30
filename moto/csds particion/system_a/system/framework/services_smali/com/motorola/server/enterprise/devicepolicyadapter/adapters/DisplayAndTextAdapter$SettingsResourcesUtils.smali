.class Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;
.super Ljava/lang/Object;
.source "DisplayAndTextAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SettingsResourcesUtils"
.end annotation


# static fields
.field private static final DEFAULT_DENSITY_VALUES:I = 0x1

.field private static final DEFAULT_DISPLAY_ID:I = 0x0

.field private static final FONT_SIZE_VALUES_RESOURCE_NAME:Ljava/lang/String; = "entryvalues_font_size"

.field private static final FONT_SIZE_VALUES_RESOURCE_TYPE:Ljava/lang/String; = "array"

.field private static final LARGER_DENSITY_VALUES:I = 0x3

.field private static final MAX_SCALE:F = 1.5f

.field private static final MIN_DIMENSION_DP:I = 0x140

.field private static final MIN_SCALE:F = 0.85f

.field private static final SETTINGS_PACKAGE_NAME:Ljava/lang/String; = "com.android.settings"

.field private static final SMALLER_DENSITY_VALUES:I = 0x1


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->mContext:Landroid/content/Context;

    .line 62
    return-void
.end method

.method private getDefaultDensity()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 124
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v0

    .line 125
    .local v0, "wm":Landroid/view/IWindowManager;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/IWindowManager;->getInitialDisplayDensity(I)I

    move-result v1

    return v1
.end method

.method private getLargerDensitiesInterval(Landroid/util/DisplayMetrics;I)F
    .registers 8
    .param p1, "metrics"    # Landroid/util/DisplayMetrics;
    .param p2, "defaultDensity"    # I

    .line 129
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 130
    .local v0, "minDimensionPx":I
    mul-int/lit16 v1, v0, 0xa0

    div-int/lit16 v1, v1, 0x140

    .line 133
    .local v1, "maxDensity":I
    int-to-float v2, v1

    int-to-float v3, p2

    div-float/2addr v2, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 135
    .local v2, "maxScale":F
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v2, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    return v3
.end method

.method private getRealMetrics()Landroid/util/DisplayMetrics;
    .registers 3

    .line 117
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 118
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDisplayNoVerify()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 120
    return-object v0
.end method

.method private getSettingsResourceId(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p1, "resourceName"    # Ljava/lang/String;
    .param p2, "resourceType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getSettingsResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "com.android.settings"

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private getSettingsResources()Landroid/content/res/Resources;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.android.settings"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getDisplayDensityValues()[I
    .registers 12

    .line 77
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getRealMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 79
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getDefaultDensity()I

    move-result v2

    .line 81
    .local v2, "defaultDensity":I
    nop

    .line 82
    invoke-direct {p0, v1, v2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getLargerDensitiesInterval(Landroid/util/DisplayMetrics;I)F

    move-result v3

    .line 84
    .local v3, "largerDensitiesInterval":F
    const/4 v4, 0x5

    new-array v4, v4, [I

    .line 87
    .local v4, "values":[I
    int-to-float v5, v2

    const v6, 0x3f59999a    # 0.85f

    mul-float/2addr v5, v6

    float-to-int v5, v5

    and-int/lit8 v5, v5, -0x2

    .line 88
    .local v5, "smallerDensity":I
    aput v5, v4, v0

    .line 90
    const/4 v6, 0x1

    aput v2, v4, v6

    .line 92
    const/4 v6, 0x2

    .line 93
    .local v6, "PREVIOUS_INDEXES_SUM":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_20
    const/4 v8, 0x3

    if-ge v7, v8, :cond_38

    .line 94
    int-to-float v8, v2

    add-int/lit8 v9, v7, 0x1

    int-to-float v9, v9

    mul-float/2addr v9, v3

    const/high16 v10, 0x3f800000    # 1.0f

    add-float/2addr v9, v10

    mul-float/2addr v8, v9

    float-to-int v8, v8

    and-int/lit8 v8, v8, -0x2

    .line 96
    .local v8, "largerDensity":I
    add-int/lit8 v9, v7, 0x2

    aput v8, v4, v9
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_33} :catch_36

    .line 93
    .end local v8    # "largerDensity":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    .line 100
    .end local v1    # "metrics":Landroid/util/DisplayMetrics;
    .end local v2    # "defaultDensity":I
    .end local v3    # "largerDensitiesInterval":F
    .end local v4    # "values":[I
    .end local v5    # "smallerDensity":I
    .end local v6    # "PREVIOUS_INDEXES_SUM":I
    .end local v7    # "i":I
    :catch_36
    move-exception v1

    goto :goto_3a

    .line 93
    .restart local v1    # "metrics":Landroid/util/DisplayMetrics;
    .restart local v2    # "defaultDensity":I
    .restart local v3    # "largerDensitiesInterval":F
    .restart local v4    # "values":[I
    .restart local v5    # "smallerDensity":I
    .restart local v6    # "PREVIOUS_INDEXES_SUM":I
    .restart local v7    # "i":I
    :cond_38
    nop

    .line 99
    .end local v7    # "i":I
    return-object v4

    .line 100
    .end local v1    # "metrics":Landroid/util/DisplayMetrics;
    .end local v2    # "defaultDensity":I
    .end local v3    # "largerDensitiesInterval":F
    .end local v4    # "values":[I
    .end local v5    # "smallerDensity":I
    .end local v6    # "PREVIOUS_INDEXES_SUM":I
    :goto_3a
    nop

    .line 101
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Error retrieving display density values"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    new-array v0, v0, [I

    return-object v0
.end method

.method public getFontSizeValues()[Ljava/lang/String;
    .registers 4

    .line 66
    :try_start_0
    const-string v0, "entryvalues_font_size"

    const-string v1, "array"

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getSettingsResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 68
    .local v0, "resourceId":I
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getSettingsResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 69
    .end local v0    # "resourceId":I
    :catch_11
    move-exception v0

    .line 70
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Error retrieving display density values"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    return-object v1
.end method
