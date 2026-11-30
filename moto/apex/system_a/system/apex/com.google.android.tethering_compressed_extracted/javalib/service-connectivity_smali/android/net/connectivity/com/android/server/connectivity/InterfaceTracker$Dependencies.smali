.class public Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker$Dependencies;
.super Ljava/lang/Object;
.source "InterfaceTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIfIndex(Ljava/lang/String;)I
    .registers 2

    .line 115
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
