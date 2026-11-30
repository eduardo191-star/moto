.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;
.super Ljava/lang/Object;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceConfigFromResource(Landroid/content/Context;)[Ljava/lang/String;
    .registers 2

    .line 185
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const/high16 p1, 0x7f030000

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaceRegexFromResource(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 179
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 180
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0e0023

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isAtLeastB()Z
    .registers 1

    .line 191
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    return p0
.end method
