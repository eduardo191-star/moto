.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IBooleanListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IBooleanListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda12;->f$1:Landroid/net/wifi/IBooleanListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda12;->f$1:Landroid/net/wifi/IBooleanListener;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$nQkSgwcRlGp9CDY1WehjHjdeusg(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method
