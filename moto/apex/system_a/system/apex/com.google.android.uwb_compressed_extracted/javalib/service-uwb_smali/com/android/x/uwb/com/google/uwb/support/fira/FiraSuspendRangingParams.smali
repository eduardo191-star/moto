.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraSuspendRangingParams.java"


# instance fields
.field private final mSuspendRangingRounds:I


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 38
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 39
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->mSuspendRangingRounds:I

    return-void
.end method

.method synthetic constructor <init>(ILcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;-><init>(I)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;
    .registers 3

    .line 60
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 64
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 66
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;

    move-result-object p0

    return-object p0

    .line 69
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 61
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;
    .registers 3

    .line 74
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$Builder;-><init>()V

    .line 76
    const-string v1, "suspend_ranging_rounds"

    .line 77
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 76
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$Builder;->setSuspendRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$Builder;

    .line 78
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;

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

.method public getSuspendRangingRounds()I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->mSuspendRangingRounds:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 3

    .line 54
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 55
    const-string v1, "suspend_ranging_rounds"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->mSuspendRangingRounds:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
