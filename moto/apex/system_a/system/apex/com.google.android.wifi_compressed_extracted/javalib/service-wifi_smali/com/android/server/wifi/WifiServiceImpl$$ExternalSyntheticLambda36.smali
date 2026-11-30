.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/ITwtStatsListener;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/ITwtStatsListener;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/net/wifi/ITwtStatsListener;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/net/wifi/ITwtStatsListener;

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$Oc9gJkWcgpzqgvNpggl2BFUnHP8(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/ITwtStatsListener;I)V

    return-void
.end method
