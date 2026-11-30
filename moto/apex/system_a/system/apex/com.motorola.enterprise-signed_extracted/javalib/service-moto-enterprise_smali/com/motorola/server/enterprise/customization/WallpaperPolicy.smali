.class public Lcom/motorola/server/enterprise/customization/WallpaperPolicy;
.super Ljava/lang/Object;
.source "WallpaperPolicy.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field protected mInputStream:Ljava/io/InputStream;

.field protected mUri:Landroid/net/Uri;

.field private mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

.field protected mWhich:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mContext:Landroid/content/Context;

    return-void
.end method

.method private isValidScreenValue()Z
    .registers 4

    .line 151
    iget v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mWhich:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_13

    const/4 v2, 0x2

    if-eq v0, v2, :cond_13

    const/4 v2, 0x3

    if-eq v0, v2, :cond_13

    .line 153
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->getDesktopFlagValue()I

    move-result p0

    if-ne v0, p0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method


# virtual methods
.method public apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I
    .registers 7

    .line 63
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->setUri(Landroid/net/Uri;)V

    .line 64
    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->setWhich(I)V

    .line 65
    invoke-virtual {p0, p3}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 68
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->preApply()V

    .line 70
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUri:Landroid/net/Uri;

    if-eqz p1, :cond_5e

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->isValidScreenValue()Z

    move-result p1

    if-eqz p1, :cond_45

    .line 79
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->openInputStream()V

    .line 80
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mInputStream:Ljava/io/InputStream;

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 81
    const-string p3, "Failure while appling wallpaper"

    if-eqz p1, :cond_3f

    .line 86
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/WallpaperManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/WallpaperManager;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 87
    invoke-virtual {v0, p1, v1, v2, p2}, Landroid/app/WallpaperManager;->setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;ZI)I

    move-result p1

    if-eqz p1, :cond_39

    .line 92
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->postApply()V

    return p1

    .line 89
    :cond_39
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 82
    :cond_3f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 75
    :cond_45
    new-instance p1, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid screen value: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mWhich:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 71
    :cond_5e
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid uri: null"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getDesktopFlagValue()I
    .registers 2

    .line 141
    const-class p0, Landroid/app/WallpaperManager;

    .line 142
    const-string v0, "FLAG_DESKTOP"

    .line 144
    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_13} :catch_14

    return p0

    :catch_14
    const/16 p0, 0x8

    return p0
.end method

.method protected openInputStream()V
    .registers 5

    .line 114
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 118
    :try_start_8
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mInputStream:Ljava/io/InputStream;

    goto :goto_25

    :catch_15
    move-exception v0

    goto :goto_26

    .line 120
    :cond_17
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mInputStream:Ljava/io/InputStream;
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_25} :catch_15

    :goto_25
    return-void

    .line 123
    :goto_26
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t find wallpaper image: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUri:Landroid/net/Uri;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected postApply()V
    .registers 4

    .line 102
    iget v0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mWhich:I

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->getDesktopFlagValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_f

    .line 103
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setReadyForWallpaper(Z)V

    goto :goto_14

    .line 105
    :cond_f
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setWallpaperMode(Z)V

    :goto_14
    return-void
.end method

.method protected preApply()V
    .registers 2

    .line 40
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    if-eqz p0, :cond_5

    return-void

    .line 41
    :cond_5
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string v0, "Invalid userData: null"

    invoke-direct {p0, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected setUri(Landroid/net/Uri;)V
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUri:Landroid/net/Uri;

    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method protected setWhich(I)V
    .registers 2

    .line 133
    iput p1, p0, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->mWhich:I

    return-void
.end method
