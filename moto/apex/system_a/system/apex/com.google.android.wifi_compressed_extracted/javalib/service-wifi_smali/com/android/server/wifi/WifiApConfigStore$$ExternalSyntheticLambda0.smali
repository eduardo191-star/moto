.class public final synthetic Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiApConfigStore;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiApConfigStore;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiApConfigStore;

    return-void
.end method


# virtual methods
.method public final onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiApConfigStore;

    check-cast p2, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiApConfigStore;->$r8$lambda$09euUo-8Htpcc0ipl8ls7ScrRmk(Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/String;)V

    return-void
.end method
