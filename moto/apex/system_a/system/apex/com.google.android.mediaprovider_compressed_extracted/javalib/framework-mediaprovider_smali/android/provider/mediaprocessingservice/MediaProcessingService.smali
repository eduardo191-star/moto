.class public abstract Landroid/provider/mediaprocessingservice/MediaProcessingService;
.super Landroid/app/Service;
.source "MediaProcessingService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/MediaProcessingService$ProcessingType;
    }
.end annotation


# static fields
.field public static final blacklist BIND_MEDIA_PROCESSING_SERVICE_PERMISSION:Ljava/lang/String; = "com.android.providers.media.permission.BIND_MEDIA_PROCESSING_SERVICE"

.field private static final blacklist DEFAULT_PROCESSING_LIMIT:I = 0xa

.field public static final blacklist SERVICE_INTERFACE:Ljava/lang/String; = "android.provider.mediaprocessingservice.MediaProcessingService"

.field private static final blacklist TAG:Ljava/lang/String; = "MediaProcessingService"


# instance fields
.field private final blacklist mInterface:Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 119
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;

    invoke-direct {v0, p0}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;-><init>(Landroid/provider/mediaprocessingservice/MediaProcessingService;)V

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService;->mInterface:Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;

    return-void
.end method


# virtual methods
.method public final whitelist onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 191
    const/4 v0, 0x0

    const-string v1, "MediaProcessingService"

    if-nez p1, :cond_b

    .line 192
    const-string v2, "Binding with a null intent"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    return-object v0

    .line 196
    :cond_b
    const-string v2, "android.provider.mediaprocessingservice.MediaProcessingService"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 197
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService;->mInterface:Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;

    return-object v0

    .line 200
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binding with incorrect action : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    return-object v0
.end method

.method public abstract blacklist onGetEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/os/OutcomeReceiver;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/provider/mediaprocessingservice/QueryProcessingResponse;",
            "Landroid/provider/mediaprocessingservice/ErrorMessage;",
            ">;)V"
        }
    .end annotation
.end method

.method public blacklist onGetProcessingLimit()I
    .registers 2

    .line 231
    const/16 v0, 0xa

    return v0
.end method

.method public abstract blacklist onProcessMedia(Ljava/util/List;Landroid/os/OutcomeReceiver;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingRequest;",
            ">;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
            ">;",
            "Landroid/provider/mediaprocessingservice/ErrorMessage;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract blacklist onProcessingRequestedPerMediaType()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method
