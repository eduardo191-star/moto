.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroRangingReconfiguredParams.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;
    .registers 3

    .line 44
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 48
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 50
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;

    move-result-object p0

    return-object p0

    .line 53
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;
    .registers 1

    .line 59
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;

    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;-><init>()V

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
