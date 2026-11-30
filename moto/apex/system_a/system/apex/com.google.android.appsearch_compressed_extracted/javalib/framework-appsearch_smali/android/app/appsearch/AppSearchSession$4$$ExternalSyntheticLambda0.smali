.class public final synthetic Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist $r8$classId:I

.field public synthetic blacklist f$0:Landroid/app/appsearch/aidl/AppSearchResultParcel;

.field public synthetic blacklist f$1:Landroid/app/appsearch/BatchResultCallback;


# direct methods
.method public synthetic constructor blacklist <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 2

    .line 1
    iget v0, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_16

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->f$0:Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 7
    .line 8
    iget-object p0, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->f$1:Landroid/app/appsearch/BatchResultCallback;

    .line 9
    .line 10
    invoke-static {v0, p0}, Landroid/app/appsearch/AppSearchSession$12;->$r8$lambda$0iVjfIj0bjXg01GhHLUYb9vwakI(Landroid/app/appsearch/aidl/AppSearchResultParcel;Landroid/app/appsearch/BatchResultCallback;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_d
    iget-object v0, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->f$0:Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 15
    .line 16
    iget-object p0, p0, Landroid/app/appsearch/AppSearchSession$4$$ExternalSyntheticLambda0;->f$1:Landroid/app/appsearch/BatchResultCallback;

    .line 17
    .line 18
    invoke-static {v0, p0}, Landroid/app/appsearch/AppSearchSession$4;->$r8$lambda$72BHIHrWSk3SuSRGsQ6sOWf8xN0(Landroid/app/appsearch/aidl/AppSearchResultParcel;Landroid/app/appsearch/BatchResultCallback;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
