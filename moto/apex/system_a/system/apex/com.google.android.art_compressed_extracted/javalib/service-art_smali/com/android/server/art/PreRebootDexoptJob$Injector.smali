.class public Lcom/android/server/art/PreRebootDexoptJob$Injector;
.super Ljava/lang/Object;
.source "PreRebootDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/PreRebootDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V
    .registers 3

    .line 688
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 689
    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob$Injector;->mContext:Landroid/content/Context;

    .line 690
    iput-object p2, p0, Lcom/android/server/art/PreRebootDexoptJob$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-void
.end method


# virtual methods
.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 710
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentTimeMillis()J
    .registers 3

    .line 727
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDeviceConfigBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    .line 718
    invoke-static {p1, p2, p3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getJobScheduler()Landroid/app/job/JobScheduler;
    .registers 2

    .line 695
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/job/JobScheduler;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/job/JobScheduler;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/app/job/JobScheduler;

    return-object p0
.end method

.method public getPreRebootDriver()Lcom/android/server/art/prereboot/PreRebootDriver;
    .registers 3

    .line 700
    new-instance v0, Lcom/android/server/art/prereboot/PreRebootDriver;

    iget-object v1, p0, Lcom/android/server/art/PreRebootDexoptJob$Injector;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/prereboot/PreRebootDriver;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V

    return-object v0
.end method

.method public getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;
    .registers 1

    .line 705
    new-instance p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;-><init>()V

    return-object p0
.end method

.method public getUpdateEngine()Landroid/os/UpdateEngine;
    .registers 1

    .line 723
    new-instance p0, Landroid/os/UpdateEngine;

    invoke-direct {p0}, Landroid/os/UpdateEngine;-><init>()V

    return-object p0
.end method
