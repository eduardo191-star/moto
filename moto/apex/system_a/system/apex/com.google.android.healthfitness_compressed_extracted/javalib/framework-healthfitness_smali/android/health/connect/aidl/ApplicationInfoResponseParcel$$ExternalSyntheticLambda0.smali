.class public final synthetic Landroid/health/connect/aidl/ApplicationInfoResponseParcel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/function/Function;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/function/Function;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/health/connect/aidl/ApplicationInfoResponseParcel$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Function;

    return-void
.end method


# virtual methods
.method public final whitelist test-api apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/health/connect/aidl/ApplicationInfoResponseParcel$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Function;

    check-cast p1, Landroid/health/connect/datatypes/AppInfo;

    invoke-static {v0, p1}, Landroid/health/connect/aidl/ApplicationInfoResponseParcel;->lambda$toMasked$1(Ljava/util/function/Function;Landroid/health/connect/datatypes/AppInfo;)Landroid/health/connect/datatypes/AppInfo;

    move-result-object p1

    return-object p1
.end method
