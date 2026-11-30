.class public Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;
.super Ljava/lang/Object;
.source "ModuleNetworkStackClient.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNetworkStack()Landroid/os/IBinder;
    .registers 1

    .line 78
    invoke-static {}, Landroid/net/NetworkStack;->getService()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method
