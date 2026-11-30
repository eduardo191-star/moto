.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IIntegerListener;

.field public final synthetic f$2:I

.field public final synthetic f$3:Z

.field public final synthetic f$4:J

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IIntegerListener;IZJJ)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$1:Landroid/net/wifi/IIntegerListener;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$2:I

    iput-boolean p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$3:Z

    iput-wide p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$4:J

    iput-wide p7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$1:Landroid/net/wifi/IIntegerListener;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$2:I

    iget-boolean v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$3:Z

    iget-wide v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$4:J

    iget-wide v6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda172;->f$5:J

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$5OxY_TJedA-pFv1kIgbI9yBchBI(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IIntegerListener;IZJJ)V

    return-void
.end method
