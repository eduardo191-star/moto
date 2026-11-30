.class public final Lcom/android/bluetooth/x/com/android/modules/utils/build/SdkLevel;
.super Ljava/lang/Object;
.source "SdkLevel.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isAtLeastPreReleaseCodename(Ljava/lang/String;)Z
    .registers 4
    .param p0    # Ljava/lang/String;
        .annotation build Lcom/android/bluetooth/x/androidx/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v1, "REL"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 82
    :cond_c
    invoke-virtual {v0, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_13

    const/4 v2, 0x1

    :cond_13
    return v2
.end method

.method public static isAtLeastR()Z
    .registers 1
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x1e
    .end annotation

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAtLeastS()Z
    .registers 1
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x1f
    .end annotation

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAtLeastSv2()Z
    .registers 1
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x20
    .end annotation

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAtLeastT()Z
    .registers 1
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x21
    .end annotation

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isAtLeastU()Z
    .registers 2
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x22
        codename = "UpsideDownCake"
    .end annotation

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_15

    const/16 v1, 0x21

    if-ne v0, v1, :cond_13

    const-string v0, "UpsideDownCake"

    .line 64
    invoke-static {v0}, Lcom/android/bluetooth/x/com/android/modules/utils/build/SdkLevel;->isAtLeastPreReleaseCodename(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method public static isAtLeastV()Z
    .registers 2
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/ChecksSdkIntAtLeast;
        api = 0x23
    .end annotation

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-ge v0, v1, :cond_15

    const/16 v1, 0x22

    if-ne v0, v1, :cond_13

    const-string v0, "VanillaIceCream"

    .line 71
    invoke-static {v0}, Lcom/android/bluetooth/x/com/android/modules/utils/build/SdkLevel;->isAtLeastPreReleaseCodename(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method
