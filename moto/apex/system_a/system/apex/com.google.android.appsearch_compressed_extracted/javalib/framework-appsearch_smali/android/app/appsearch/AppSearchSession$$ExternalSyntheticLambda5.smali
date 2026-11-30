.class public final synthetic Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist $r8$classId:I

.field public synthetic blacklist f$0:Ljava/util/function/Consumer;

.field public synthetic blacklist f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor blacklist <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->$r8$classId:I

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
    iget v0, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_1a

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->f$0:Ljava/util/function/Consumer;

    .line 7
    .line 8
    iget-object p0, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->f$1:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Ljava/lang/Exception;

    .line 11
    .line 12
    invoke-static {v0, p0}, Landroid/app/appsearch/AppSearchSession;->$r8$lambda$Rgzl-kTE3mIuG7lquP1HK4gimv4(Ljava/util/function/Consumer;Ljava/lang/Exception;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_f
    iget-object v0, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->f$0:Ljava/util/function/Consumer;

    .line 17
    .line 18
    iget-object p0, p0, Landroid/app/appsearch/AppSearchSession$$ExternalSyntheticLambda5;->f$1:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 21
    .line 22
    invoke-static {v0, p0}, Landroid/app/appsearch/AppSearchSession;->$r8$lambda$5NOZjntWJnfIy52KXcKO5POe6NM(Ljava/util/function/Consumer;Landroid/app/appsearch/InternalSetSchemaResponse;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
