.class Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;
.super Lcom/android/server/art/BackgroundDexoptJob$Result;
.source "BackgroundDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/BackgroundDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FatalErrorResult"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 330
    invoke-direct {p0}, Lcom/android/server/art/BackgroundDexoptJob$Result;-><init>()V

    return-void
.end method
