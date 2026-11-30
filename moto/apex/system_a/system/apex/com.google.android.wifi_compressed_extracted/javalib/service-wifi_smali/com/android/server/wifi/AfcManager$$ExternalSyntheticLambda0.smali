.class public final synthetic Lcom/android/server/wifi/AfcManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AfcManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AfcManager;

    check-cast p1, Landroid/location/Location;

    invoke-static {p0, p1}, Lcom/android/server/wifi/AfcManager;->$r8$lambda$ReodKV20A9B1hW0ADifwJFsGumY(Lcom/android/server/wifi/AfcManager;Landroid/location/Location;)V

    return-void
.end method
