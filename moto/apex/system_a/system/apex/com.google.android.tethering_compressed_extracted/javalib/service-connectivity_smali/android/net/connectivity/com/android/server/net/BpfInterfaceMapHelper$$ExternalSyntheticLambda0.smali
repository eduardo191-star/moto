.class public final synthetic Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    check-cast p2, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->$r8$lambda$RrXMG3XHzT1Xa6brmBHnQiTJXxc(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
