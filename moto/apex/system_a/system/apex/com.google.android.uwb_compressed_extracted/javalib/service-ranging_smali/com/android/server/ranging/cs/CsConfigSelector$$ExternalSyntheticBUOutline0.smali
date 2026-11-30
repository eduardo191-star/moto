.class public final synthetic Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticBUOutline0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static synthetic m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 0
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Peer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x8

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method
