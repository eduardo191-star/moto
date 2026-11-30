.class public final Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
.super Ljava/lang/Object;
.source "DohParamsParcel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private dohpath:Ljava/lang/String;

.field private ips:[Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private port:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const-string v0, ""

    iput-object v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->name:Ljava/lang/String;

    const/4 v1, 0x0

    .line 24
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->ips:[Ljava/lang/String;

    .line 29
    iput-object v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->dohpath:Ljava/lang/String;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->port:I

    return-void
.end method


# virtual methods
.method public build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    .registers 5

    .line 40
    new-instance v0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    iget-object v1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->name:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->ips:[Ljava/lang/String;

    iget-object v3, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->dohpath:Ljava/lang/String;

    iget p0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->port:I

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public setDohpath(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    .registers 2

    .line 31
    iput-object p1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->dohpath:Ljava/lang/String;

    return-object p0
.end method

.method public setIps([Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    .registers 2

    .line 26
    iput-object p1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->ips:[Ljava/lang/String;

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    .registers 2

    .line 21
    iput-object p1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setPort(I)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    .registers 2

    .line 36
    iput p1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->port:I

    return-object p0
.end method
