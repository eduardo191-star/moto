.class public final synthetic Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda18;->f$0:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda18;->f$0:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    return-void
.end method
