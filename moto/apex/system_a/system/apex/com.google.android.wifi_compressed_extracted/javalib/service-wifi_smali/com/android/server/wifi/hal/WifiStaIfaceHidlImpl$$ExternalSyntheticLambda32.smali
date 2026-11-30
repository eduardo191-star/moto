.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;[B)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;->f$1:[B

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;->f$1:[B

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->$r8$lambda$noIRQBS5kuCeJPdfIfpSaII96y0(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
