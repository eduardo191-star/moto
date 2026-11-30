.class public Lcom/android/server/ranging/RangingService;
.super Lcom/android/server/SystemService;
.source "RangingService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RangingService"


# instance fields
.field private final mRangingImpl:Lcom/android/server/ranging/RangingServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 30
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v0, Lcom/android/server/ranging/RangingServiceImpl;

    new-instance v1, Lcom/android/server/ranging/RangingInjector;

    new-instance v2, Lcom/android/server/uwb/UwbContext;

    invoke-direct {v2, p1}, Lcom/android/server/uwb/UwbContext;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v2}, Lcom/android/server/ranging/RangingInjector;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, v1}, Lcom/android/server/ranging/RangingServiceImpl;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;)V

    iput-object v0, p0, Lcom/android/server/ranging/RangingService;->mRangingImpl:Lcom/android/server/ranging/RangingServiceImpl;

    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 37
    const-string v0, "RangingService"

    const-string v1, "Registering Ranging service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    const-string v0, "ranging"

    iget-object v1, p0, Lcom/android/server/ranging/RangingService;->mRangingImpl:Lcom/android/server/ranging/RangingServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
