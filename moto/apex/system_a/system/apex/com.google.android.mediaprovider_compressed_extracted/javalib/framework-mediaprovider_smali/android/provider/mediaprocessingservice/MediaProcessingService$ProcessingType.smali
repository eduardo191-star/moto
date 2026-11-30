.class public interface abstract annotation Landroid/provider/mediaprocessingservice/MediaProcessingService$ProcessingType;
.super Ljava/lang/Object;
.source "MediaProcessingService.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/MediaProcessingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "ProcessingType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final blacklist CUSTOM_OEM_PROCESSING:I = 0x10

.field public static final blacklist DEFAULT_LOCATION_PROCESSING:I = 0x2

.field public static final blacklist DEFAULT_MEDIA_LABELS_PROCESSING:I = 0x8

.field public static final blacklist DEFAULT_METADATA_PROCESSING:I = 0x4
