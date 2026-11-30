.class Landroid/net/http/internal/org/chromium/base/IAndroidInfo$1;
.super Ljava/lang/Object;
.source "IAndroidInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/net/http/internal/org/chromium/base/IAndroidInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
    .registers 3
    .param p1, "_aidl_source"    # Landroid/os/Parcel;

    .line 32
    new-instance v0, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;-><init>()V

    .line 33
    .local v0, "_aidl_out":Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/IAndroidInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 34
    return-object v0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 29
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/base/IAndroidInfo$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/net/http/internal/org/chromium/base/IAndroidInfo;
    .registers 3
    .param p1, "_aidl_size"    # I

    .line 38
    new-array v0, p1, [Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 29
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/base/IAndroidInfo$1;->newArray(I)[Landroid/net/http/internal/org/chromium/base/IAndroidInfo;

    move-result-object p1

    return-object p1
.end method
