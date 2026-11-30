.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda19;->f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda19;->f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$FbXsRdfsh2gag3odOZd1FJz8ui0(Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
