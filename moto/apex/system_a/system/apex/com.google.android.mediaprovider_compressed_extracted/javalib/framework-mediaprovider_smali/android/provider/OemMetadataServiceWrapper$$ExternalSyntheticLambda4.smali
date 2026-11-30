.class public final synthetic Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/provider/OemMetadataServiceWrapper;

.field public final synthetic blacklist f$1:Landroid/os/ParcelFileDescriptor;

.field public final synthetic blacklist f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/provider/OemMetadataServiceWrapper;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$0:Landroid/provider/OemMetadataServiceWrapper;

    iput-object p2, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$1:Landroid/os/ParcelFileDescriptor;

    iput-object p3, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final whitelist test-api call()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$0:Landroid/provider/OemMetadataServiceWrapper;

    iget-object v1, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$1:Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Landroid/provider/OemMetadataServiceWrapper$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Landroid/provider/OemMetadataServiceWrapper;->$r8$lambda$NCuYrX0ZhaQGu89IP-o5MtxWJSM(Landroid/provider/OemMetadataServiceWrapper;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
