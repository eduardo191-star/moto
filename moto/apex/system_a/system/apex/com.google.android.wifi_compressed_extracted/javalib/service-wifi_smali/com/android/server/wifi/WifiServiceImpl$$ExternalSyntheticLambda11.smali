.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/ITwtCapabilitiesListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/ITwtCapabilitiesListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/net/wifi/ITwtCapabilitiesListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/net/wifi/ITwtCapabilitiesListener;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$o0WYMoz9pNySEsbKpFqeRb1DZnI(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/ITwtCapabilitiesListener;)V

    return-void
.end method
