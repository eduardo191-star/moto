.class public final synthetic Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda1;->f$0:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData$$ExternalSyntheticLambda1;->f$0:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    check-cast p1, [B

    invoke-static {p0, p1}, Lcom/android/server/uwb/data/ServiceProfileData;->$r8$lambda$46Q6kMC4oI2RVw_xsD54__s3eEo(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;[B)V

    return-void
.end method
