.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Landroid/net/wifi/ScanResult;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$4QQyUr2Z2jHV_PzRhlPP-GTdzv8(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method
