.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda107;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda107;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda107;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda107;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda107;->f$1:I

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$BoJ0HMZ6IgynQj5_wLSN3HYNmNE(Lcom/android/server/wifi/WifiServiceImpl;I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method
