.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;
.super Ljava/lang/Object;
.source "DisplayAndTextAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 19
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->mContext:Landroid/content/Context;

    .line 25
    return-void
.end method


# virtual methods
.method public getAvailableDisplayDensityValues()[I
    .registers 3

    .line 28
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;

    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;-><init>(Landroid/content/Context;)V

    .line 29
    .local v0, "utils":Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getDisplayDensityValues()[I

    move-result-object v1

    return-object v1
.end method

.method public getAvailableFontSizeValues()[Ljava/lang/String;
    .registers 4

    .line 34
    :try_start_0
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;

    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;-><init>(Landroid/content/Context;)V

    .line 35
    .local v0, "utils":Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;->getFontSizeValues()[Ljava/lang/String;

    move-result-object v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-object v1

    .line 36
    .end local v0    # "utils":Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter$SettingsResourcesUtils;
    :catch_c
    move-exception v0

    .line 37
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->TAG:Ljava/lang/String;

    const-string v2, "Error retrieving font sizes"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    return-object v1
.end method
