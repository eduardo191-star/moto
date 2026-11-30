.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ClientModeImpl;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;JLjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-wide p2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$1:J

    iput-object p4, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-wide v1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$1:J

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$-WAQK-IGAxegbOi5CT_k84jgIN0(Lcom/android/server/wifi/ClientModeImpl;JLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
