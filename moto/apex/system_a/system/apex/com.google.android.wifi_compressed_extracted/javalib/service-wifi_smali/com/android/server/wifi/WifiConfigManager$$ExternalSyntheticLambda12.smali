.class public final synthetic Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigManager;->$r8$lambda$05WvUKCqdBstF308mQi6M3rTViw(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
