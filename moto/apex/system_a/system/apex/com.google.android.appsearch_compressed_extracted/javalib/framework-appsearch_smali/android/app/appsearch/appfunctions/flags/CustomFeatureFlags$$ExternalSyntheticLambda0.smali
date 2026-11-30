.class public final synthetic Landroid/app/appsearch/appfunctions/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic blacklist $r8$classId:I


# direct methods
.method public synthetic constructor blacklist <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/appfunctions/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    iget p0, p0, Landroid/app/appsearch/appfunctions/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    check-cast p1, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_1c

    .line 6
    .line 7
    .line 8
    invoke-interface {p1}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableDynamicAppFunctions()Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :pswitch_c
    invoke-interface {p1}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppFunctionPermissionV2()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    :pswitch_11
    invoke-interface {p1}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppInteractionApi()Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0

    .line 23
    :pswitch_16
    invoke-interface {p1}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppFunctionManager()Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    return p0

    .line 28
    nop

    .line 29
    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_16
        :pswitch_11
        :pswitch_c
    .end packed-switch
.end method
