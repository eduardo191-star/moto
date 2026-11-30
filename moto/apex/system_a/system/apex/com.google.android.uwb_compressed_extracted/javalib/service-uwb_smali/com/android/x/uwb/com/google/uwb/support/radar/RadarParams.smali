.class public abstract Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.super Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.source "RadarParams.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method

.method public static isCorrectProtocol(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 44
    const-string v0, "radar"

    invoke-static {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 39
    const-string p0, "radar"

    return-object p0
.end method
