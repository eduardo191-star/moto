.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda1;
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
    check-cast p1, Landroid/content/pm/ResolveInfo;

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->$r8$lambda$kElKQkJTCM37a3fcvUZxeRtwK3A(Landroid/content/pm/ResolveInfo;)Z

    move-result p0

    return p0
.end method
