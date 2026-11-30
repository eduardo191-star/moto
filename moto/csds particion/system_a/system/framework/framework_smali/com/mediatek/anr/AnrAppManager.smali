.class public Lcom/mediatek/anr/AnrAppManager;
.super Ljava/lang/Object;
.source "AnrAppManager.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist dumpMessage(Z)V
    .registers 2
    .param p1, "dumpAll"    # Z

    .line 41
    return-void
.end method

.method public blacklist setMessageLogger(Landroid/os/Looper;)V
    .registers 2
    .param p1, "looper"    # Landroid/os/Looper;

    .line 40
    return-void
.end method
