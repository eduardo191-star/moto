.class public Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;
.super Ljava/lang/Object;
.source "PrivateAddressCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public isFeatureNotChickenedOut(Ljava/lang/String;)Z
    .registers 2

    .line 109
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
