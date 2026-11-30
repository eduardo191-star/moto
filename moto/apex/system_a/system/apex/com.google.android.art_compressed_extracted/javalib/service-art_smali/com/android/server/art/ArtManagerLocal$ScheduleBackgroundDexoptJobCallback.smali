.class public interface abstract Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;
.super Ljava/lang/Object;
.source "ArtManagerLocal.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ScheduleBackgroundDexoptJobCallback"
.end annotation


# virtual methods
.method public abstract onOverrideJobInfo(Landroid/app/job/JobInfo$Builder;)V
.end method
