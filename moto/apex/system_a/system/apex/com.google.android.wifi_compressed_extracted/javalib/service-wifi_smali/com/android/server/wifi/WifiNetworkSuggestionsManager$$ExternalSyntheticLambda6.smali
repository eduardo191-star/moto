.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$130Xj2gR4a1_zJpc9OLLwUsrZVA(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)I

    move-result p0

    return p0
.end method
