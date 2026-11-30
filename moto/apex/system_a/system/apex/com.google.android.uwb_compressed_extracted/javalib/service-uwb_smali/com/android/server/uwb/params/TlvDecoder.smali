.class public abstract Lcom/android/server/uwb/params/TlvDecoder;
.super Ljava/lang/Object;
.source "TlvDecoder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;
    .registers 3

    .line 31
    const-string v0, "fira"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 32
    new-instance p0, Lcom/android/server/uwb/params/FiraDecoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/FiraDecoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 34
    :cond_e
    const-string v0, "ccc"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 35
    new-instance p0, Lcom/android/server/uwb/params/CccDecoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccDecoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 37
    :cond_1c
    const-string v0, "aliro"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 38
    new-instance p0, Lcom/android/server/uwb/params/AliroDecoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroDecoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    .line 40
    :cond_2a
    const-string v0, "radar"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 41
    new-instance p0, Lcom/android/server/uwb/params/RadarDecoder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/RadarDecoder;-><init>()V

    return-object p0

    .line 43
    :cond_38
    const-string v0, "generic"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_46

    .line 44
    new-instance p0, Lcom/android/server/uwb/params/GenericDecoder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/GenericDecoder;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    return-object p0

    :cond_46
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.end method
