.class public final synthetic Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/DppManager$1;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:[I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/DppManager$1;ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/DppManager$1;

    iput p2, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$4:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/DppManager$1;

    iget v1, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;->f$4:[I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/DppManager$1;->$r8$lambda$d792GGzEzqXOaY9ULxMx7TY12J4(Lcom/android/server/wifi/DppManager$1;ILjava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method
