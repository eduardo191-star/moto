.class public interface abstract Lcom/android/server/art/IDexoptChrootSetup;
.super Ljava/lang/Object;
.source "IDexoptChrootSetup.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/IDexoptChrootSetup$Stub;
    }
.end annotation


# virtual methods
.method public abstract init()V
.end method

.method public abstract setUp(Ljava/lang/String;Z)V
.end method

.method public abstract tearDown(Z)V
.end method
