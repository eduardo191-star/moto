.class public final synthetic Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

    iput-object p2, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->$r8$lambda$8y4HIaXKUpx1dXS1izxJ73KPb-c(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;)V

    return-void
.end method
