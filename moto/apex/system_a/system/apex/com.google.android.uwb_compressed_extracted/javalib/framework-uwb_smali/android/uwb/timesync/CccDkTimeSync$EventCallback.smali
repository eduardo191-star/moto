.class public interface abstract Landroid/uwb/timesync/CccDkTimeSync$EventCallback;
.super Ljava/lang/Object;
.source "CccDkTimeSync.java"

# interfaces
.implements Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/CccDkTimeSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventCallback"
.end annotation


# virtual methods
.method public abstract blacklist onRegisterFailure()V
.end method

.method public abstract blacklist onRegisterSuccess()V
.end method
