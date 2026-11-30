.class public Landroid/net/http/internal/org/chromium/base/ApiCompatibilityUtils;
.super Ljava/lang/Object;
.source "ApiCompatibilityUtils.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "ApiCompatUtil"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 43
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist checkPermission(Landroid/content/Context;Ljava/lang/String;II)I
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "permission"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "uid"    # I

    .line 94
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 95
    :catch_5
    move-exception v0

    .line 99
    .local v0, "e":Ljava/lang/RuntimeException;
    const/4 v1, -0x1

    return v1
.end method

.method public static blacklist clearHandwritingBoundsOffsetBottom(Landroid/view/View;)V
    .registers 10
    .param p0, "view"    # Landroid/view/View;

    .line 191
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_7

    return-void

    .line 196
    :cond_7
    :try_start_7
    const-class v0, Landroid/view/View;

    const-string v1, "getHandwritingBoundsOffsetTop"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 197
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 199
    .local v0, "offsetTop":F
    const-class v1, Landroid/view/View;

    const-string v3, "getHandwritingBoundsOffsetLeft"

    new-array v4, v2, [Ljava/lang/Class;

    .line 200
    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 202
    .local v1, "offsetLeft":F
    const-class v3, Landroid/view/View;

    const-string v4, "getHandwritingBoundsOffsetRight"

    new-array v5, v2, [Ljava/lang/Class;

    .line 203
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 205
    .local v3, "offsetRight":F
    const-class v4, Landroid/view/View;

    const-string v5, "setHandwritingBoundsOffsets"

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x2

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v7, v6, v8

    .line 206
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 212
    .local v4, "setHandwritingBoundsOffsets":Ljava/lang/reflect/Method;
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v5, v6, v7, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7f
    .catch Ljava/lang/IllegalAccessException; {:try_start_7 .. :try_end_7f} :catch_81
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_7 .. :try_end_7f} :catch_81
    .catch Ljava/lang/NoSuchMethodException; {:try_start_7 .. :try_end_7f} :catch_81
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7f} :catch_81

    .line 218
    nop

    .end local v0    # "offsetTop":F
    .end local v1    # "offsetLeft":F
    .end local v3    # "offsetRight":F
    .end local v4    # "setHandwritingBoundsOffsets":Ljava/lang/reflect/Method;
    goto :goto_82

    .line 213
    :catch_81
    move-exception v0

    .line 219
    :goto_82
    return-void
.end method

.method private static blacklist getBackgroundActivityStartAllowAlwaysMode()I
    .registers 3

    .line 160
    :try_start_0
    const-class v0, Landroid/app/ActivityOptions;

    .line 161
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "MODE_BACKGROUND_ACTIVITY_START_ALLOW_ALWAYS"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 162
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 163
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2
    :try_end_11
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_11} :catch_12
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_11} :catch_12

    return v2

    .line 164
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_12
    move-exception v0

    .line 165
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Background start mode cannot be found."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist getBitmapByUri(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 3
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    nop

    .line 231
    invoke-static {p0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getBytesUtf8(Ljava/lang/String;)[B
    .registers 2
    .param p0, "str"    # Ljava/lang/String;

    .line 54
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .registers 3
    .param p0, "res"    # Landroid/content/res/Resources;
    .param p1, "id"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 63
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/ApiCompatibilityUtils;->getDrawableForDensity(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getDrawableForDensity(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;
    .registers 5
    .param p0, "res"    # Landroid/content/res/Resources;
    .param p1, "id"    # I
    .param p2, "density"    # I

    .line 71
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskReads()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    .line 77
    .local v0, "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    const/4 v1, 0x0

    if-nez p2, :cond_c

    .line 78
    :try_start_7
    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .local v1, "ret":Landroid/graphics/drawable/Drawable;
    goto :goto_10

    .line 80
    .end local v1    # "ret":Landroid/graphics/drawable/Drawable;
    :cond_c
    invoke-virtual {p0, p1, p2, v1}, Landroid/content/res/Resources;->getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_16

    .line 82
    .restart local v1    # "ret":Landroid/graphics/drawable/Drawable;
    :goto_10
    nop

    .line 83
    nop

    .line 85
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 83
    return-object v1

    .line 85
    .end local v1    # "ret":Landroid/graphics/drawable/Drawable;
    :catchall_16
    move-exception v1

    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 86
    throw v1
.end method

.method public static blacklist getTargetableDisplayIds(Landroid/app/Activity;)Ljava/util/List;
    .registers 11
    .param p0, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 113
    nop

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    .local v0, "displayList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-nez p0, :cond_9

    return-object v0

    .line 116
    :cond_9
    nop

    .line 117
    const-string v1, "display"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 118
    .local v1, "displayManager":Landroid/hardware/display/DisplayManager;
    if-nez v1, :cond_15

    return-object v0

    .line 119
    :cond_15
    invoke-virtual {v1}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v2

    .line 120
    .local v2, "displays":[Landroid/view/Display;
    nop

    .line 121
    const-string v3, "activity"

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 122
    .local v3, "am":Landroid/app/ActivityManager;
    array-length v4, v2

    const/4 v5, 0x0

    :goto_24
    if-ge v5, v4, :cond_50

    aget-object v6, v2, v5

    .line 123
    .local v6, "display":Landroid/view/Display;
    invoke-virtual {v6}, Landroid/view/Display;->getState()I

    move-result v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_4d

    .line 126
    invoke-virtual {v6}, Landroid/view/Display;->getDisplayId()I

    move-result v7

    new-instance v8, Landroid/content/Intent;

    .line 127
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-direct {v8, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 124
    invoke-virtual {v3, p0, v7, v8}, Landroid/app/ActivityManager;->isActivityStartAllowedOnDisplay(Landroid/content/Context;ILandroid/content/Intent;)Z

    move-result v7

    if-eqz v7, :cond_4d

    .line 128
    invoke-virtual {v6}, Landroid/view/Display;->getDisplayId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    .end local v6    # "display":Landroid/view/Display;
    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_24

    .line 131
    :cond_50
    return-object v0
.end method

.method public static blacklist isRunningInUserTestHarness()Z
    .registers 1

    .line 222
    nop

    .line 223
    invoke-static {}, Landroid/app/ActivityManager;->isRunningInUserTestHarness()Z

    move-result v0

    return v0
.end method

.method public static blacklist setActivityOptionsBackgroundActivityStartAllowAlways(Landroid/app/ActivityOptions;)V
    .registers 3
    .param p0, "options"    # Landroid/app/ActivityOptions;

    .line 145
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_7

    return-void

    .line 147
    :cond_7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-gt v0, v1, :cond_12

    .line 148
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    goto :goto_1a

    .line 151
    :cond_12
    nop

    .line 152
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApiCompatibilityUtils;->getBackgroundActivityStartAllowAlwaysMode()I

    move-result v0

    .line 151
    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 154
    :goto_1a
    return-void
.end method

.method public static blacklist setCreatorActivityOptionsBackgroundActivityStartMode(Landroid/app/ActivityOptions;)V
    .registers 3
    .param p0, "options"    # Landroid/app/ActivityOptions;

    .line 177
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_7

    return-void

    .line 178
    :cond_7
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentCreatorBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 180
    return-void
.end method
