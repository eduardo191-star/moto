.class public abstract Lcom/android/server/uwb/params/TlvEncoder;
.super Ljava/lang/Object;
.source "TlvEncoder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEncoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvEncoder;
    .registers 3

    .line 34
    const-string v0, "fira"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 35
    new-instance p0, Lcom/android/server/uwb/params/FiraEncoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/FiraEncoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 37
    :cond_e
    const-string v0, "ccc"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 38
    new-instance p0, Lcom/android/server/uwb/params/CccEncoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccEncoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 40
    :cond_1c
    const-string v0, "aliro"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 41
    new-instance p0, Lcom/android/server/uwb/params/AliroEncoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroEncoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 43
    :cond_2a
    const-string p1, "radar"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    .line 44
    new-instance p0, Lcom/android/server/uwb/params/RadarEncoder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/RadarEncoder;-><init>()V

    return-object p0

    .line 46
    :cond_38
    const-string p1, "rftest"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_46

    .line 47
    new-instance p0, Lcom/android/server/uwb/params/RfTestEncoder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/RfTestEncoder;-><init>()V

    return-object p0

    :cond_46
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
.end method
