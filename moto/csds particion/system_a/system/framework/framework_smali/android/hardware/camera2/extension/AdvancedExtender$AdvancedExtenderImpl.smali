.class final Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;
.super Landroid/hardware/camera2/extension/IAdvancedExtenderImpl$Stub;
.source "AdvancedExtender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/camera2/extension/AdvancedExtender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AdvancedExtenderImpl"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/hardware/camera2/extension/AdvancedExtender;


# direct methods
.method private constructor blacklist <init>(Landroid/hardware/camera2/extension/AdvancedExtender;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 278
    iput-object p1, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-direct {p0}, Landroid/hardware/camera2/extension/IAdvancedExtenderImpl$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/hardware/camera2/extension/AdvancedExtender;Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;-><init>(Landroid/hardware/camera2/extension/AdvancedExtender;)V

    return-void
.end method


# virtual methods
.method public blacklist getAvailableCaptureRequestKeys(Ljava/lang/String;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .registers 12
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 326
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    .line 327
    invoke-virtual {v0, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getAvailableCaptureRequestKeys(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 329
    .local v0, "supportedCaptureKeys":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/camera2/CaptureRequest$Key;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_45

    .line 330
    new-instance v1, Landroid/hardware/camera2/impl/CameraMetadataNative;

    invoke-direct {v1}, Landroid/hardware/camera2/impl/CameraMetadataNative;-><init>()V

    .line 331
    .local v1, "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    iget-object v2, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-virtual {v2, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getMetadataVendorId(Ljava/lang/String;)J

    move-result-wide v2

    .line 332
    .local v2, "vendorId":J
    invoke-virtual {v1, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->setVendorId(J)V

    .line 333
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    .line 334
    .local v4, "requestKeyTags":[I
    const/4 v5, 0x0

    .line 335
    .local v5, "i":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 336
    .local v7, "key":Landroid/hardware/camera2/CaptureRequest$Key;
    add-int/lit8 v8, v5, 0x1

    .end local v5    # "i":I
    .local v8, "i":I
    invoke-virtual {v7}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->getTag(Ljava/lang/String;J)I

    move-result v9

    aput v9, v4, v5

    .line 337
    .end local v7    # "key":Landroid/hardware/camera2/CaptureRequest$Key;
    move v5, v8

    goto :goto_25

    .line 338
    .end local v8    # "i":I
    .restart local v5    # "i":I
    :cond_3f
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_REQUEST_KEYS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v6, v4}, Landroid/hardware/camera2/impl/CameraMetadataNative;->set(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 340
    return-object v1

    .line 343
    .end local v1    # "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    .end local v2    # "vendorId":J
    .end local v4    # "requestKeyTags":[I
    .end local v5    # "i":I
    :cond_45
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getAvailableCaptureResultKeys(Ljava/lang/String;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .registers 12
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 348
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    .line 349
    invoke-virtual {v0, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getAvailableCaptureResultKeys(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 351
    .local v0, "supportedResultKeys":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/camera2/CaptureResult$Key;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_45

    .line 352
    new-instance v1, Landroid/hardware/camera2/impl/CameraMetadataNative;

    invoke-direct {v1}, Landroid/hardware/camera2/impl/CameraMetadataNative;-><init>()V

    .line 353
    .local v1, "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    iget-object v2, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-virtual {v2, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getMetadataVendorId(Ljava/lang/String;)J

    move-result-wide v2

    .line 354
    .local v2, "vendorId":J
    invoke-virtual {v1, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->setVendorId(J)V

    .line 355
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    .line 356
    .local v4, "resultKeyTags":[I
    const/4 v5, 0x0

    .line 357
    .local v5, "i":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/CaptureResult$Key;

    .line 358
    .local v7, "key":Landroid/hardware/camera2/CaptureResult$Key;
    add-int/lit8 v8, v5, 0x1

    .end local v5    # "i":I
    .local v8, "i":I
    invoke-virtual {v7}, Landroid/hardware/camera2/CaptureResult$Key;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->getTag(Ljava/lang/String;J)I

    move-result v9

    aput v9, v4, v5

    .line 359
    .end local v7    # "key":Landroid/hardware/camera2/CaptureResult$Key;
    move v5, v8

    goto :goto_25

    .line 360
    .end local v8    # "i":I
    .restart local v5    # "i":I
    :cond_3f
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_RESULT_KEYS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v6, v4}, Landroid/hardware/camera2/impl/CameraMetadataNative;->set(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 362
    return-object v1

    .line 365
    .end local v1    # "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    .end local v2    # "vendorId":J
    .end local v4    # "resultKeyTags":[I
    .end local v5    # "i":I
    :cond_45
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getAvailableCharacteristicsKeyValues(Ljava/lang/String;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .registers 13
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 383
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    .line 384
    invoke-virtual {v0}, Landroid/hardware/camera2/extension/AdvancedExtender;->getAvailableCharacteristicsKeyValues()Ljava/util/List;

    move-result-object v0

    .line 386
    .local v0, "entries":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;>;>;"
    if-eqz v0, :cond_70

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_70

    .line 387
    new-instance v1, Landroid/hardware/camera2/impl/CameraMetadataNative;

    invoke-direct {v1}, Landroid/hardware/camera2/impl/CameraMetadataNative;-><init>()V

    .line 388
    .local v1, "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    iget-object v2, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-static {v2}, Landroid/hardware/camera2/extension/AdvancedExtender;->-$$Nest$fgetmMetadataVendorIdMap(Landroid/hardware/camera2/extension/AdvancedExtender;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 389
    iget-object v2, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-static {v2}, Landroid/hardware/camera2/extension/AdvancedExtender;->-$$Nest$fgetmMetadataVendorIdMap(Landroid/hardware/camera2/extension/AdvancedExtender;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_35

    :cond_30
    const-wide v2, 0x7fffffffffffffffL

    .line 390
    .local v2, "vendorId":J
    :goto_35
    invoke-virtual {v1, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->setVendorId(J)V

    .line 391
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    .line 392
    .local v4, "characteristicsKeyTags":[I
    const/4 v5, 0x0

    .line 393
    .local v5, "i":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_43
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    .line 394
    .local v7, "entry":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;>;"
    iget-object v8, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8}, Landroid/hardware/camera2/CameraCharacteristics$Key;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2, v3}, Landroid/hardware/camera2/impl/CameraMetadataNative;->getTag(Ljava/lang/String;J)I

    move-result v8

    .line 395
    .local v8, "tag":I
    add-int/lit8 v9, v5, 0x1

    .end local v5    # "i":I
    .local v9, "i":I
    aput v8, v4, v5

    .line 396
    iget-object v5, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CameraCharacteristics$Key;

    iget-object v10, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v1, v5, v10}, Landroid/hardware/camera2/impl/CameraMetadataNative;->set(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 397
    .end local v7    # "entry":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;>;"
    .end local v8    # "tag":I
    move v5, v9

    goto :goto_43

    .line 398
    .end local v9    # "i":I
    .restart local v5    # "i":I
    :cond_6a
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CHARACTERISTICS_KEYS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v6, v4}, Landroid/hardware/camera2/impl/CameraMetadataNative;->set(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 401
    return-object v1

    .line 404
    .end local v1    # "ret":Landroid/hardware/camera2/impl/CameraMetadataNative;
    .end local v2    # "vendorId":J
    .end local v4    # "characteristicsKeyTags":[I
    .end local v5    # "i":I
    :cond_70
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getEstimatedCaptureLatencyRange(Ljava/lang/String;Landroid/hardware/camera2/extension/Size;I)Landroid/hardware/camera2/extension/LatencyRange;
    .registers 5
    .param p1, "cameraId"    # Ljava/lang/String;
    .param p2, "outputSize"    # Landroid/hardware/camera2/extension/Size;
    .param p3, "format"    # I

    .line 314
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSessionProcessor()Landroid/hardware/camera2/extension/ISessionProcessorImpl;
    .registers 3

    .line 319
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-virtual {v0}, Landroid/hardware/camera2/extension/AdvancedExtender;->getSessionProcessor()Landroid/hardware/camera2/extension/SessionProcessor;

    move-result-object v0

    .line 320
    .local v0, "processor":Landroid/hardware/camera2/extension/SessionProcessor;
    iget-object v1, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    invoke-static {v1}, Landroid/hardware/camera2/extension/AdvancedExtender;->-$$Nest$fgetmCameraUsageTracker(Landroid/hardware/camera2/extension/AdvancedExtender;)Landroid/hardware/camera2/extension/CameraUsageTracker;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/extension/SessionProcessor;->setCameraUsageTracker(Landroid/hardware/camera2/extension/CameraUsageTracker;)V

    .line 321
    invoke-virtual {v0}, Landroid/hardware/camera2/extension/SessionProcessor;->getSessionProcessorBinder()Landroid/hardware/camera2/extension/ISessionProcessorImpl;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getSupportedCaptureOutputResolutions(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p1, "cameraId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/extension/SizeList;",
            ">;"
        }
    .end annotation

    .line 306
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    .line 307
    invoke-virtual {v0, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getSupportedCaptureOutputResolutions(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 306
    invoke-static {v0}, Landroid/hardware/camera2/extension/AdvancedExtender;->-$$Nest$sminitializeParcelable(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSupportedPostviewResolutions(Landroid/hardware/camera2/extension/Size;)Ljava/util/List;
    .registers 3
    .param p1, "captureSize"    # Landroid/hardware/camera2/extension/Size;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/extension/Size;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/extension/SizeList;",
            ">;"
        }
    .end annotation

    .line 295
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSupportedPreviewOutputResolutions(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p1, "cameraId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/extension/SizeList;",
            ">;"
        }
    .end annotation

    .line 300
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    .line 301
    invoke-virtual {v0, p1}, Landroid/hardware/camera2/extension/AdvancedExtender;->getSupportedPreviewOutputResolutions(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 300
    invoke-static {v0}, Landroid/hardware/camera2/extension/AdvancedExtender;->-$$Nest$sminitializeParcelable(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist init(Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .param p1, "cameraId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/hardware/camera2/impl/CameraMetadataNative;",
            ">;)V"
        }
    .end annotation

    .line 288
    .local p2, "charsMapNative":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;>;"
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    new-instance v1, Landroid/hardware/camera2/extension/CharacteristicsMap;

    invoke-direct {v1, p2}, Landroid/hardware/camera2/extension/CharacteristicsMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, p1, v1}, Landroid/hardware/camera2/extension/AdvancedExtender;->initialize(Ljava/lang/String;Landroid/hardware/camera2/extension/CharacteristicsMap;)V

    .line 289
    return-void
.end method

.method public blacklist isCaptureProcessProgressAvailable()Z
    .registers 2

    .line 371
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isExtensionAvailable(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 5
    .param p1, "cameraId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/hardware/camera2/impl/CameraMetadataNative;",
            ">;)Z"
        }
    .end annotation

    .line 282
    .local p2, "charsMapNative":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;>;"
    iget-object v0, p0, Landroid/hardware/camera2/extension/AdvancedExtender$AdvancedExtenderImpl;->this$0:Landroid/hardware/camera2/extension/AdvancedExtender;

    new-instance v1, Landroid/hardware/camera2/extension/CharacteristicsMap;

    invoke-direct {v1, p2}, Landroid/hardware/camera2/extension/CharacteristicsMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, p1, v1}, Landroid/hardware/camera2/extension/AdvancedExtender;->isExtensionAvailable(Ljava/lang/String;Landroid/hardware/camera2/extension/CharacteristicsMap;)Z

    move-result v0

    return v0
.end method

.method public blacklist isPostviewAvailable()Z
    .registers 2

    .line 377
    const/4 v0, 0x0

    return v0
.end method
