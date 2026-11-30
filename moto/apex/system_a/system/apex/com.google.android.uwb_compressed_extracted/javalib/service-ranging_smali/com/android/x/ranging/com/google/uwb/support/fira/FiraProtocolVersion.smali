.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;
.super Lcom/android/x/ranging/com/google/uwb/support/base/ProtocolVersion;
.source "FiraProtocolVersion.java"


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/uwb/support/base/ProtocolVersion;-><init>(II)V

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 4

    .line 32
    const-string v0, "\\."

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 33
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    .line 37
    new-instance p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    return-object p0

    .line 34
    :cond_1f
    const-string v0, "Invalid protocol version: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
