.class public Landroid/graphics/pdf/PdfProcessor;
.super Ljava/lang/Object;
.source "PdfProcessor.java"


# static fields
.field public static final blacklist PDF_FORM_TYPE_ACRO_FORM:I = 0x1

.field public static final blacklist PDF_FORM_TYPE_NONE:I = 0x0

.field public static final blacklist PDF_FORM_TYPE_XFA_FOREGROUND:I = 0x3

.field public static final blacklist PDF_FORM_TYPE_XFA_FULL:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "PdfProcessor"

.field private static final blacklist sPdfiumLock:Ljava/lang/Object;


# instance fields
.field private final blacklist mPageAnnotationsIdManagerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/PdfPageComponentsIdManager;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPageObjectIdManagerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/PdfPageComponentsIdManager;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

.field private final blacklist mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 83
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 5

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    invoke-static {}, Landroid/graphics/pdf/PdfDocumentProxy;->loadLibPdf()V

    .line 92
    new-instance v0, Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 93
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    .line 94
    invoke-virtual {v2}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;-><init>(IJ)V

    iput-object v0, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    .line 97
    return-void
.end method

.method private blacklist applyEditSetText(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .registers 8
    .param p1, "pageNum"    # I
    .param p2, "editRecord"    # Landroid/graphics/pdf/models/FormEditRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/pdf/models/FormEditRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 544
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Can\'t apply set text record without text"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 546
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getText()Ljava/lang/String;

    move-result-object v0

    .line 547
    .local v0, "text":Ljava/lang/String;
    sget-object v1, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v1

    .line 548
    :try_start_10
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 549
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getWidgetIndex()I

    move-result v3

    invoke-virtual {v2, p1, v3, v0}, Landroid/graphics/pdf/PdfDocumentProxy;->setFormFieldText(IILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 551
    .local v2, "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    if-eqz v2, :cond_21

    .line 554
    monitor-exit v1

    return-object v2

    .line 552
    :cond_21
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Cannot set form field text on this widget."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "text":Ljava/lang/String;
    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    throw v3

    .line 555
    .end local v2    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    .restart local v0    # "text":Ljava/lang/String;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    :catchall_29
    move-exception v2

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_29

    throw v2
.end method

.method private blacklist applyEditTypeClick(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .registers 8
    .param p1, "pageNum"    # I
    .param p2, "editRecord"    # Landroid/graphics/pdf/models/FormEditRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/pdf/models/FormEditRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 515
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getClickPoint()Landroid/graphics/Point;

    move-result-object v0

    const-string v1, "Can\'t apply click edit record without point"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 517
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getClickPoint()Landroid/graphics/Point;

    move-result-object v0

    .line 518
    .local v0, "clickPoint":Landroid/graphics/Point;
    sget-object v1, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v1

    .line 519
    :try_start_10
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 520
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    iget v3, v0, Landroid/graphics/Point;->x:I

    iget v4, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, p1, v3, v4}, Landroid/graphics/pdf/PdfDocumentProxy;->clickOnPage(III)Ljava/util/List;

    move-result-object v2

    .line 521
    .local v2, "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    if-eqz v2, :cond_21

    .line 524
    monitor-exit v1

    return-object v2

    .line 522
    :cond_21
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Cannot click on this widget."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "clickPoint":Landroid/graphics/Point;
    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    throw v3

    .line 525
    .end local v2    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    .restart local v0    # "clickPoint":Landroid/graphics/Point;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    :catchall_29
    move-exception v2

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_29

    throw v2
.end method

.method private blacklist applyEditTypeSetIndices(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .registers 8
    .param p1, "pageNum"    # I
    .param p2, "editRecord"    # Landroid/graphics/pdf/models/FormEditRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/pdf/models/FormEditRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 530
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 531
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 532
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getSelectedIndices()[I

    move-result-object v1

    .line 533
    .local v1, "selectedIndices":[I
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 534
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getWidgetIndex()I

    move-result v3

    .line 533
    invoke-virtual {v2, p1, v3, v1}, Landroid/graphics/pdf/PdfDocumentProxy;->setFormFieldSelectedIndices(II[I)Ljava/util/List;

    move-result-object v2

    .line 535
    .local v2, "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    if-eqz v2, :cond_18

    .line 538
    monitor-exit v0

    return-object v2

    .line 536
    :cond_18
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Cannot set selected indices on this widget."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    throw v3

    .line 539
    .end local v1    # "selectedIndices":[I
    .end local v2    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "editRecord":Landroid/graphics/pdf/models/FormEditRecord;
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw v1
.end method

.method private blacklist assertPdfDocumentNotNull()V
    .registers 3

    .line 936
    iget-object v0, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    const-string v1, "PdfDocumentProxy cannot be null"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 937
    return-void
.end method

.method private blacklist clipInBitmap(Landroid/graphics/Rect;Landroid/graphics/Bitmap;)Z
    .registers 6
    .param p1, "clip"    # Landroid/graphics/Rect;
    .param p2, "destination"    # Landroid/graphics/Bitmap;

    .line 928
    const/4 v0, 0x1

    if-nez p1, :cond_4

    .line 929
    return v0

    .line 931
    :cond_4
    iget v1, p1, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_1d

    iget v1, p1, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_1d

    iget v1, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_1d

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    .line 932
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    .line 931
    :goto_1e
    return v0
.end method

.method private blacklist cloneWithoutSecurity(Landroid/os/ParcelFileDescriptor;)V
    .registers 4
    .param p1, "destination"    # Landroid/os/ParcelFileDescriptor;

    .line 909
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 910
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 911
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->cloneWithoutSecurity(Landroid/os/ParcelFileDescriptor;)Z

    .line 912
    monitor-exit v0

    .line 913
    return-void

    .line 912
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method private blacklist getAnnotationApiType(I)I
    .registers 3
    .param p1, "annotationType"    # I
    .annotation runtime Landroid/graphics/pdf/logging/PdfEventLogger$ApiTypes$ApiType;
    .end annotation

    .line 940
    packed-switch p1, :pswitch_data_c

    .line 951
    const/4 v0, 0x0

    return v0

    .line 948
    :pswitch_5
    const/4 v0, 0x7

    return v0

    .line 945
    :pswitch_7
    const/4 v0, 0x6

    return v0

    .line 942
    :pswitch_9
    const/4 v0, 0x5

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist getPageObjectApiType(I)I
    .registers 3
    .param p1, "pageObjectType"    # I
    .annotation runtime Landroid/graphics/pdf/logging/PdfEventLogger$ApiTypes$ApiType;
    .end annotation

    .line 957
    packed-switch p1, :pswitch_data_c

    .line 968
    const/4 v0, 0x0

    return v0

    .line 962
    :pswitch_5
    const/4 v0, 0x3

    return v0

    .line 965
    :pswitch_7
    const/4 v0, 0x4

    return v0

    .line 959
    :pswitch_9
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist saveAs(Landroid/os/ParcelFileDescriptor;)V
    .registers 4
    .param p1, "destination"    # Landroid/os/ParcelFileDescriptor;

    .line 921
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 922
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 923
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->saveAs(Landroid/os/ParcelFileDescriptor;)Z

    .line 924
    monitor-exit v0

    .line 925
    return-void

    .line 924
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method


# virtual methods
.method public blacklist addPageAnnotation(ILandroid/graphics/pdf/component/PdfAnnotation;)I
    .registers 9
    .param p1, "pageNum"    # I
    .param p2, "annotation"    # Landroid/graphics/pdf/component/PdfAnnotation;

    .line 635
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 636
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 637
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/pdf/PdfDocumentProxy;->addPageAnnotation(ILandroid/graphics/pdf/component/PdfAnnotation;)I

    move-result v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_46

    .line 638
    .local v1, "addedAnnotationIndex":I
    nop

    .line 639
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 638
    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_31

    .line 645
    nop

    .line 646
    :try_start_14
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v4

    invoke-direct {p0, v4}, Landroid/graphics/pdf/PdfProcessor;->getAnnotationApiType(I)I

    move-result v4

    .line 645
    invoke-virtual {v2, v4, v3, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 649
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    invoke-virtual {v2, v1}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIdForIndex(I)I

    move-result v2

    monitor-exit v0

    return v2

    .line 639
    :cond_31
    nop

    .line 640
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v4

    invoke-direct {p0, v4}, Landroid/graphics/pdf/PdfProcessor;->getAnnotationApiType(I)I

    move-result v4

    .line 639
    const/4 v5, 0x2

    invoke-virtual {v2, v4, v5, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 643
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Failed to add annotation"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    throw v2

    .line 650
    .end local v1    # "addedAnnotationIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    :catchall_46
    move-exception v1

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_14 .. :try_end_48} :catchall_46

    throw v1
.end method

.method public blacklist addPageObject(ILandroid/graphics/pdf/component/PdfPageObject;)I
    .registers 9
    .param p1, "pageNum"    # I
    .param p2, "pageObject"    # Landroid/graphics/pdf/component/PdfPageObject;

    .line 816
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 817
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 818
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/pdf/PdfDocumentProxy;->addPageObject(ILandroid/graphics/pdf/component/PdfPageObject;)I

    move-result v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_46

    .line 819
    .local v1, "addedObjectIndex":I
    nop

    .line 820
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 819
    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_31

    .line 826
    nop

    .line 827
    :try_start_14
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v4

    invoke-direct {p0, v4}, Landroid/graphics/pdf/PdfProcessor;->getPageObjectApiType(I)I

    move-result v4

    .line 826
    invoke-virtual {v2, v4, v3, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 830
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    invoke-virtual {v2, v1}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIdForIndex(I)I

    move-result v2

    monitor-exit v0

    return v2

    .line 820
    :cond_31
    nop

    .line 821
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v4

    invoke-direct {p0, v4}, Landroid/graphics/pdf/PdfProcessor;->getPageObjectApiType(I)I

    move-result v4

    .line 820
    const/4 v5, 0x2

    invoke-virtual {v2, v4, v5, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 824
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Failed to add PageObject"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    throw v2

    .line 831
    .end local v1    # "addedObjectIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    :catchall_46
    move-exception v1

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_14 .. :try_end_48} :catchall_46

    throw v1
.end method

.method public blacklist applyEdit(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .registers 6
    .param p1, "pageNum"    # I
    .param p2, "editRecord"    # Landroid/graphics/pdf/models/FormEditRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/pdf/models/FormEditRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 501
    const-string v0, "Edit record cannot be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 502
    const/4 v0, 0x1

    if-ltz p1, :cond_a

    move v1, v0

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    const-string v2, "Invalid page number"

    invoke-static {v1, v2}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 503
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getType()I

    move-result v1

    if-nez v1, :cond_1b

    .line 504
    invoke-direct {p0, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->applyEditTypeClick(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 505
    :cond_1b
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getType()I

    move-result v1

    if-ne v1, v0, :cond_26

    .line 506
    invoke-direct {p0, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->applyEditTypeSetIndices(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 507
    :cond_26
    invoke-virtual {p2}, Landroid/graphics/pdf/models/FormEditRecord;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_32

    .line 508
    invoke-direct {p0, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->applyEditSetText(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 510
    :cond_32
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist create(Landroid/os/ParcelFileDescriptor;Landroid/graphics/pdf/LoadParams;)V
    .registers 16
    .param p1, "fileDescriptor"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "params"    # Landroid/graphics/pdf/LoadParams;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 115
    .local v1, "loadingStartTime":J
    const-string v0, "Input FD cannot be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 116
    invoke-virtual {p0}, Landroid/graphics/pdf/PdfProcessor;->ensurePdfDestroyed()V

    .line 118
    :try_start_c
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    sget v3, Landroid/system/OsConstants;->SEEK_SET:I

    const-wide/16 v4, 0x0

    invoke-static {v0, v4, v5, v3}, Landroid/system/Os;->lseek(Ljava/io/FileDescriptor;JI)J
    :try_end_17
    .catch Landroid/system/ErrnoException; {:try_start_c .. :try_end_17} :catch_a8

    .line 121
    nop

    .line 123
    if-eqz p2, :cond_1f

    invoke-virtual {p2}, Landroid/graphics/pdf/LoadParams;->getPassword()Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    move-object v3, v0

    .line 124
    .local v3, "password":Ljava/lang/String;
    sget-object v4, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v4

    .line 125
    :try_start_24
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v0

    invoke-static {v0, v3}, Landroid/graphics/pdf/PdfDocumentProxy;->createFromFd(ILjava/lang/String;)Landroid/graphics/pdf/models/jni/LoadPdfResult;

    move-result-object v0

    .line 127
    .local v0, "result":Landroid/graphics/pdf/models/jni/LoadPdfResult;
    sget-object v5, Landroid/graphics/pdf/PdfProcessor$1;->$SwitchMap$android$graphics$pdf$models$jni$PdfStatus:[I

    iget-object v6, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->status:Landroid/graphics/pdf/models/jni/PdfStatus;

    invoke-virtual {v6}, Landroid/graphics/pdf/models/jni/PdfStatus;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_b2

    .line 167
    iget-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    goto :goto_90

    .line 150
    :pswitch_3c
    iget-object v5, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->pdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    iput-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 153
    iget-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v5}, Landroid/graphics/pdf/PdfDocumentProxy;->isPdfLinearized()Z

    move-result v5

    if-eqz v5, :cond_4a

    .line 154
    const/4 v5, 0x1

    goto :goto_4b

    .line 155
    :cond_4a
    const/4 v5, 0x2

    :goto_4b
    move v11, v5

    .line 158
    .local v11, "linearizationType":I
    iget-object v6, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v1

    iget v9, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->pdfSizeInKb:F

    iget-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 163
    invoke-virtual {v5}, Landroid/graphics/pdf/PdfDocumentProxy;->getNumPages()I

    move-result v12

    .line 158
    const/4 v10, 0x1

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfLoadReportedEvent(JFIII)V

    .line 164
    .end local v11    # "linearizationType":I
    nop

    .line 176
    .end local v0    # "result":Landroid/graphics/pdf/models/jni/LoadPdfResult;
    monitor-exit v4

    .line 177
    return-void

    .line 140
    .restart local v0    # "result":Landroid/graphics/pdf/models/jni/LoadPdfResult;
    :pswitch_62
    iget-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 141
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    iget v8, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->pdfSizeInKb:F

    .line 140
    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, -0x1

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfLoadReportedEvent(JFIII)V

    .line 146
    new-instance v5, Ljava/lang/SecurityException;

    const-string v6, "Password required to access document"

    invoke-direct {v5, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v1    # "loadingStartTime":J
    .end local v3    # "password":Ljava/lang/String;
    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .end local p2    # "params":Landroid/graphics/pdf/LoadParams;
    throw v5

    .line 130
    .restart local v1    # "loadingStartTime":J
    .restart local v3    # "password":Ljava/lang/String;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .restart local p2    # "params":Landroid/graphics/pdf/LoadParams;
    :pswitch_79
    iget-object v5, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    iget v8, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->pdfSizeInKb:F

    .line 130
    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, -0x1

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfLoadReportedEvent(JFIII)V

    .line 136
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Unable to load the document!"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "loadingStartTime":J
    .end local v3    # "password":Ljava/lang/String;
    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .end local p2    # "params":Landroid/graphics/pdf/LoadParams;
    throw v5

    .line 168
    .restart local v1    # "loadingStartTime":J
    .restart local v3    # "password":Ljava/lang/String;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .restart local p2    # "params":Landroid/graphics/pdf/LoadParams;
    :goto_90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    iget v8, v0, Landroid/graphics/pdf/models/jni/LoadPdfResult;->pdfSizeInKb:F

    .line 167
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfLoadReportedEvent(JFIII)V

    .line 173
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v6, "Unexpected error has occurred!"

    invoke-direct {v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v1    # "loadingStartTime":J
    .end local v3    # "password":Ljava/lang/String;
    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .end local p2    # "params":Landroid/graphics/pdf/LoadParams;
    throw v5

    .line 176
    .end local v0    # "result":Landroid/graphics/pdf/models/jni/LoadPdfResult;
    .restart local v1    # "loadingStartTime":J
    .restart local v3    # "password":Ljava/lang/String;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "fileDescriptor":Landroid/os/ParcelFileDescriptor;
    .restart local p2    # "params":Landroid/graphics/pdf/LoadParams;
    :catchall_a5
    move-exception v0

    monitor-exit v4
    :try_end_a7
    .catchall {:try_start_24 .. :try_end_a7} :catchall_a5

    throw v0

    .line 119
    .end local v3    # "password":Ljava/lang/String;
    :catch_a8
    move-exception v0

    .line 120
    .local v0, "ee":Landroid/system/ErrnoException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "File descriptor not seekable"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    nop

    :pswitch_data_b2
    .packed-switch 0x1
        :pswitch_79
        :pswitch_79
        :pswitch_79
        :pswitch_62
        :pswitch_3c
    .end packed-switch
.end method

.method public blacklist ensurePdfDestroyed()V
    .registers 6

    .line 560
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 561
    :try_start_3
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_20

    if-eqz v1, :cond_1e

    .line 563
    const/4 v1, 0x0

    :try_start_8
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2}, Landroid/graphics/pdf/PdfDocumentProxy;->destroy()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_10

    .line 567
    :goto_d
    :try_start_d
    iput-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_20

    .line 568
    goto :goto_1e

    .line 564
    :catchall_10
    move-exception v2

    .line 565
    .local v2, "t":Ljava/lang/Throwable;
    :try_start_11
    const-string v3, "PdfProcessor"

    const-string v4, "Error closing PdfDocumentProxy"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_19

    goto :goto_d

    .line 567
    .end local v2    # "t":Ljava/lang/Throwable;
    :catchall_19
    move-exception v2

    :try_start_1a
    iput-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 568
    nop

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    throw v2

    .line 570
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    :cond_1e
    :goto_1e
    monitor-exit v0

    .line 571
    return-void

    .line 570
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_20

    throw v1
.end method

.method public blacklist getDocumentLinearizationType()I
    .registers 3

    .line 407
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 408
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 409
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocumentProxy;->isPdfLinearized()Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x2

    goto :goto_11

    .line 410
    :cond_10
    const/4 v1, 0x1

    :goto_11
    monitor-exit v0

    .line 409
    return v1

    .line 411
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method blacklist getFormWidgetInfoAtIndex(II)Landroid/graphics/pdf/models/FormWidgetInfo;
    .registers 7
    .param p1, "pageNum"    # I
    .param p2, "annotationIndex"    # I

    .line 464
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 465
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 466
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/pdf/PdfDocumentProxy;->getFormWidgetInfo(II)Landroid/graphics/pdf/models/FormWidgetInfo;

    move-result-object v1

    .line 467
    .local v1, "result":Landroid/graphics/pdf/models/FormWidgetInfo;
    if-eqz v1, :cond_10

    .line 470
    monitor-exit v0

    return-object v1

    .line 468
    :cond_10
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "No widget found at this index."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotationIndex":I
    throw v2

    .line 471
    .end local v1    # "result":Landroid/graphics/pdf/models/FormWidgetInfo;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotationIndex":I
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public blacklist getFormWidgetInfoAtPosition(III)Landroid/graphics/pdf/models/FormWidgetInfo;
    .registers 8
    .param p1, "pageNum"    # I
    .param p2, "x"    # I
    .param p3, "y"    # I

    .line 477
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 478
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 479
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1, p2, p3}, Landroid/graphics/pdf/PdfDocumentProxy;->getFormWidgetInfo(III)Landroid/graphics/pdf/models/FormWidgetInfo;

    move-result-object v1

    .line 480
    .local v1, "result":Landroid/graphics/pdf/models/FormWidgetInfo;
    if-eqz v1, :cond_10

    .line 483
    monitor-exit v0

    return-object v1

    .line 481
    :cond_10
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "No widget found at point."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "x":I
    .end local p3    # "y":I
    throw v2

    .line 484
    .end local v1    # "result":Landroid/graphics/pdf/models/FormWidgetInfo;
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "x":I
    .restart local p3    # "y":I
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public blacklist getFormWidgetInfos(I[I)Ljava/util/List;
    .registers 5
    .param p1, "pageNum"    # I
    .param p2, "types"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/models/FormWidgetInfo;",
            ">;"
        }
    .end annotation

    .line 449
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 450
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 451
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/pdf/PdfDocumentProxy;->getFormWidgetInfos(I[I)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 452
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getNumPages()I
    .registers 3

    .line 181
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 183
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocumentProxy;->getNumPages()I

    move-result v1

    monitor-exit v0

    return v1

    .line 184
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getPageAnnotations(I)Ljava/util/List;
    .registers 10
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfAnnotation;",
            ">;>;"
        }
    .end annotation

    .line 600
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 601
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 602
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    .line 603
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 604
    .local v1, "pageAnnotationIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageAnnotations(I)Ljava/util/List;

    move-result-object v2

    .line 605
    .local v2, "pdfAnnotations":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/component/PdfAnnotation;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 606
    .local v3, "pdfAnnotationIdPairs":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfAnnotation;>;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_43

    .line 607
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_40

    .line 608
    new-instance v5, Landroid/util/Pair;

    .line 609
    invoke-virtual {v1, v4}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIdForIndex(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 610
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/pdf/component/PdfAnnotation;

    invoke-direct {v5, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 608
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 606
    :cond_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 613
    .end local v4    # "i":I
    :cond_43
    iget-object v4, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v7, v6}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 617
    monitor-exit v0

    return-object v3

    .line 618
    .end local v1    # "pageAnnotationIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "pdfAnnotations":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/component/PdfAnnotation;>;"
    .end local v3    # "pdfAnnotationIdPairs":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfAnnotation;>;>;"
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_4d

    throw v1
.end method

.method public blacklist getPageGotoLinks(I)Ljava/util/List;
    .registers 4
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageGotoLinkContent;",
            ">;"
        }
    .end annotation

    .line 372
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 373
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 374
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageGotoLinks(I)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 375
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getPageHeight(I)I
    .registers 4
    .param p1, "pageNum"    # I

    .line 237
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 238
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 239
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageHeight(I)I

    move-result v1

    monitor-exit v0

    return v1

    .line 240
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getPageImageContents(I)Ljava/util/List;
    .registers 5
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageImageContent;",
            ">;"
        }
    .end annotation

    .line 214
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 215
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 216
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageAltText(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/graphics/pdf/PdfProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/graphics/pdf/PdfProcessor$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 217
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    monitor-exit v0

    .line 216
    return-object v1

    .line 218
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw v1
.end method

.method public blacklist getPageLinkContents(I)Ljava/util/List;
    .registers 4
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageLinkContent;",
            ">;"
        }
    .end annotation

    .line 364
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 365
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 366
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageLinks(I)Landroid/graphics/pdf/models/jni/LinkRects;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/pdf/models/jni/LinkRects;->unflattenToList()Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 367
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist getPageObjects(I)Ljava/util/List;
    .registers 10
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfPageObject;",
            ">;>;"
        }
    .end annotation

    .line 737
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 739
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 740
    .local v1, "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageObjects(I)Ljava/util/List;

    move-result-object v2

    .line 741
    .local v2, "pageObjects":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/component/PdfPageObject;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 742
    .local v3, "pageObjectIdPairs":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfPageObject;>;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_43

    .line 743
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_40

    .line 744
    new-instance v5, Landroid/util/Pair;

    .line 745
    invoke-virtual {v1, v4}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIdForIndex(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/pdf/component/PdfPageObject;

    invoke-direct {v5, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 744
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    :cond_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 748
    .end local v4    # "i":I
    :cond_43
    iget-object v4, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v7, v6}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 752
    monitor-exit v0

    return-object v3

    .line 753
    .end local v1    # "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "pageObjects":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/component/PdfPageObject;>;"
    .end local v3    # "pageObjectIdPairs":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfPageObject;>;>;"
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_4d

    throw v1
.end method

.method public blacklist getPageTextContents(I)Ljava/util/List;
    .registers 5
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageTextContent;",
            ">;"
        }
    .end annotation

    .line 197
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 198
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 199
    new-instance v1, Landroid/graphics/pdf/content/PdfPageTextContent;

    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageText(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/pdf/content/PdfPageTextContent;-><init>(Ljava/lang/String;)V

    .line 200
    .local v1, "content":Landroid/graphics/pdf/content/PdfPageTextContent;
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 201
    .end local v1    # "content":Landroid/graphics/pdf/content/PdfPageTextContent;
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public blacklist getPageWidth(I)I
    .registers 4
    .param p1, "pageNum"    # I

    .line 226
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 227
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 228
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->getPageWidth(I)I

    move-result v1

    monitor-exit v0

    return v1

    .line 229
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getPdfFormType()I
    .registers 4

    .line 420
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 421
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 422
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocumentProxy;->getFormType()I

    move-result v1

    .line 423
    .local v1, "pdfFormType":I
    packed-switch v1, :pswitch_data_18

    .line 426
    const/4 v2, 0x0

    goto :goto_12

    .line 425
    :pswitch_11
    move v2, v1

    .line 426
    :goto_12
    monitor-exit v0

    .line 423
    return v2

    .line 428
    .end local v1    # "pdfFormType":I
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1

    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_11
        :pswitch_11
        :pswitch_11
    .end packed-switch
.end method

.method public blacklist getTopPageObjectAtPosition(ILandroid/graphics/PointF;[I)Landroid/util/Pair;
    .registers 11
    .param p1, "pageNum"    # I
    .param p2, "point"    # Landroid/graphics/PointF;
    .param p3, "types"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/PointF;",
            "[I)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfPageObject;",
            ">;"
        }
    .end annotation

    .line 780
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 781
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 782
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 783
    .local v1, "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1, p2, p3}, Landroid/graphics/pdf/PdfDocumentProxy;->getTopPageObjectAtPosition(ILandroid/graphics/PointF;[I)Landroid/util/Pair;

    move-result-object v2

    .line 786
    .local v2, "pageObjectPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfPageObject;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x5

    const/4 v6, 0x1

    if-eq v3, v4, :cond_56

    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v3, :cond_2a

    goto :goto_56

    .line 795
    :cond_2a
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/pdf/component/PdfPageObject;

    .line 796
    invoke-virtual {v4}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v4

    invoke-direct {p0, v4}, Landroid/graphics/pdf/PdfProcessor;->getPageObjectApiType(I)I

    move-result v4

    .line 795
    invoke-virtual {v3, v4, v6, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 799
    new-instance v3, Landroid/util/Pair;

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIdForIndex(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Landroid/graphics/pdf/component/PdfPageObject;

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    monitor-exit v0

    return-object v3

    .line 789
    :cond_56
    :goto_56
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v6, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 793
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 802
    .end local v1    # "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "pageObjectPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroid/graphics/pdf/component/PdfPageObject;>;"
    :catchall_5f
    move-exception v1

    monitor-exit v0
    :try_end_61
    .catchall {:try_start_3 .. :try_end_61} :catchall_5f

    throw v1
.end method

.method public blacklist releasePage(I)V
    .registers 5
    .param p1, "pageNum"    # I

    .line 394
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 395
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 396
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->releasePage(I)V

    .line 399
    monitor-exit v0

    .line 400
    return-void

    .line 399
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public blacklist removePageAnnotation(II)V
    .registers 10
    .param p1, "pageNum"    # I
    .param p2, "annotationId"    # I

    .line 662
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 663
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 664
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    .line 665
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 666
    .local v1, "pdfAnnotationsIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIndexForId(I)I

    move-result v2

    .line 667
    .local v2, "annotationIndex":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_3b

    .line 671
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v3, p1, v2}, Landroid/graphics/pdf/PdfDocumentProxy;->removePageAnnotation(II)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v3, :cond_2e

    .line 678
    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->deleteId(I)V

    .line 679
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 683
    .end local v1    # "pdfAnnotationsIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "annotationIndex":I
    monitor-exit v0

    .line 684
    return-void

    .line 672
    .restart local v1    # "pdfAnnotationsIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .restart local v2    # "annotationIndex":I
    :cond_2e
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    invoke-virtual {v3, v4, v5, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 676
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Annotation cannot be removed."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotationId":I
    throw v3

    .line 668
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotationId":I
    :cond_3b
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Unknown annotationId. getPageAnnotations() call never made?"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotationId":I
    throw v3

    .line 683
    .end local v1    # "pdfAnnotationsIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "annotationIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotationId":I
    :catchall_43
    move-exception v1

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_43

    throw v1
.end method

.method public blacklist removePageObject(II)V
    .registers 10
    .param p1, "pageNum"    # I
    .param p2, "objectId"    # I

    .line 878
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 879
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 880
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    .line 881
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 882
    .local v1, "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIndexForId(I)I

    move-result v2

    .line 883
    .local v2, "objectIndex":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_3b

    .line 887
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v3, p1, v2}, Landroid/graphics/pdf/PdfDocumentProxy;->removePageObject(II)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v3, :cond_2e

    .line 894
    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->deleteId(I)V

    .line 895
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 899
    .end local v1    # "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "objectIndex":I
    monitor-exit v0

    .line 900
    return-void

    .line 888
    .restart local v1    # "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .restart local v2    # "objectIndex":I
    :cond_2e
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    invoke-virtual {v3, v4, v5, v5}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 892
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Page object cannot be removed."

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "objectId":I
    throw v3

    .line 884
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "objectId":I
    :cond_3b
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Unknown objectId. getPageObjects() call never made ?"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "objectId":I
    throw v3

    .line 899
    .end local v1    # "pageObjectIdManager":Landroid/graphics/pdf/PdfPageComponentsIdManager;
    .end local v2    # "objectIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "objectId":I
    :catchall_43
    move-exception v1

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_43

    throw v1
.end method

.method public blacklist renderPage(ILandroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/pdf/RenderParams;Z)V
    .registers 24
    .param p1, "pageNum"    # I
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "destClip"    # Landroid/graphics/Rect;
    .param p4, "transform"    # Landroid/graphics/Matrix;
    .param p5, "params"    # Landroid/graphics/pdf/RenderParams;
    .param p6, "renderFormFields"    # Z

    .line 252
    move-object/from16 v1, p0

    move-object/from16 v4, p2

    move-object/from16 v13, p3

    const-string v0, "Destination bitmap cannot be null"

    invoke-static {v4, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 253
    const-string v0, "RenderParams cannot be null"

    move-object/from16 v14, p5

    invoke-static {v14, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 254
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-ne v0, v2, :cond_1e

    move v0, v3

    goto :goto_1f

    :cond_1e
    move v0, v5

    :goto_1f
    const-string v2, "Unsupported pixel format"

    invoke-static {v0, v2}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 256
    if-eqz p4, :cond_2f

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Matrix;->isAffine()Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_2f

    :cond_2d
    move v0, v5

    goto :goto_30

    :cond_2f
    :goto_2f
    move v0, v3

    :goto_30
    const-string v2, "Transform not affine"

    invoke-static {v0, v2}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 258
    invoke-virtual {v14}, Landroid/graphics/pdf/RenderParams;->getRenderMode()I

    move-result v10

    .line 259
    .local v10, "renderMode":I
    if-eq v10, v3, :cond_40

    const/4 v0, 0x2

    if-ne v10, v0, :cond_3f

    goto :goto_40

    :cond_3f
    move v3, v5

    :cond_40
    :goto_40
    const-string v0, "Unsupported render mode"

    invoke-static {v3, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 261
    invoke-direct {v1, v13, v4}, Landroid/graphics/pdf/PdfProcessor;->clipInBitmap(Landroid/graphics/Rect;Landroid/graphics/Bitmap;)Z

    move-result v0

    const-string v2, "destClip not in bounds"

    invoke-static {v0, v2}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 262
    if-eqz v13, :cond_53

    iget v0, v13, Landroid/graphics/Rect;->left:I

    goto :goto_54

    :cond_53
    move v0, v5

    :goto_54
    move v2, v0

    .line 263
    .local v2, "contentLeft":I
    if-eqz v13, :cond_59

    iget v5, v13, Landroid/graphics/Rect;->top:I

    :cond_59
    move v6, v5

    .line 264
    .local v6, "contentTop":I
    if-eqz v13, :cond_5f

    iget v0, v13, Landroid/graphics/Rect;->right:I

    goto :goto_63

    :cond_5f
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_63
    move v7, v0

    .line 265
    .local v7, "contentRight":I
    if-eqz v13, :cond_69

    iget v0, v13, Landroid/graphics/Rect;->bottom:I

    goto :goto_6d

    :cond_69
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    :goto_6d
    move v8, v0

    .line 268
    .local v8, "contentBottom":I
    if-nez p4, :cond_91

    .line 269
    sub-int v0, v7, v2

    .line 270
    .local v0, "clipWidth":I
    sub-int v3, v8, v6

    .line 271
    .local v3, "clipHeight":I
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 272
    .end local p4    # "transform":Landroid/graphics/Matrix;
    .local v5, "transform":Landroid/graphics/Matrix;
    int-to-float v9, v0

    invoke-virtual/range {p0 .. p1}, Landroid/graphics/pdf/PdfProcessor;->getPageWidth(I)I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v9, v11

    int-to-float v11, v3

    .line 273
    invoke-virtual/range {p0 .. p1}, Landroid/graphics/pdf/PdfProcessor;->getPageHeight(I)I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    .line 272
    invoke-virtual {v5, v9, v11}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 274
    int-to-float v9, v2

    int-to-float v11, v6

    invoke-virtual {v5, v9, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    move-object v15, v5

    goto :goto_93

    .line 268
    .end local v0    # "clipWidth":I
    .end local v3    # "clipHeight":I
    .end local v5    # "transform":Landroid/graphics/Matrix;
    .restart local p4    # "transform":Landroid/graphics/Matrix;
    :cond_91
    move-object/from16 v15, p4

    .line 277
    .end local p4    # "transform":Landroid/graphics/Matrix;
    .local v15, "transform":Landroid/graphics/Matrix;
    :goto_93
    const/16 v0, 0x9

    new-array v9, v0, [F

    .line 278
    .local v9, "transformArr":[F
    invoke-virtual {v15, v9}, Landroid/graphics/Matrix;->getValues([F)V

    .line 280
    sget-object v16, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v16

    .line 281
    :try_start_9d
    invoke-direct {v1}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_b2

    .line 282
    move v5, v2

    .end local v2    # "contentLeft":I
    .local v5, "contentLeft":I
    :try_start_a1
    iget-object v2, v1, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 291
    invoke-virtual {v14}, Landroid/graphics/pdf/RenderParams;->getRenderAnnotations()I

    move-result v11

    .line 282
    move/from16 v3, p1

    move/from16 v12, p6

    invoke-virtual/range {v2 .. v12}, Landroid/graphics/pdf/PdfDocumentProxy;->render(ILandroid/graphics/Bitmap;IIII[FIIZ)Z

    .line 293
    monitor-exit v16

    .line 294
    return-void

    .line 293
    :catchall_b0
    move-exception v0

    goto :goto_b4

    .end local v5    # "contentLeft":I
    .restart local v2    # "contentLeft":I
    :catchall_b2
    move-exception v0

    move v5, v2

    .end local v2    # "contentLeft":I
    .restart local v5    # "contentLeft":I
    :goto_b4
    monitor-exit v16
    :try_end_b5
    .catchall {:try_start_a1 .. :try_end_b5} :catchall_b0

    throw v0
.end method

.method public blacklist retainPage(I)V
    .registers 6
    .param p1, "pageNum"    # I

    .line 380
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 381
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 382
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 383
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    invoke-direct {v3}, Landroid/graphics/pdf/PdfPageComponentsIdManager;-><init>()V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    :cond_20
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a

    .line 386
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    invoke-direct {v3}, Landroid/graphics/pdf/PdfPageComponentsIdManager;-><init>()V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    :cond_3a
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1, p1}, Landroid/graphics/pdf/PdfDocumentProxy;->retainPage(I)V

    .line 389
    monitor-exit v0

    .line 390
    return-void

    .line 389
    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw v1
.end method

.method public blacklist scaleForPrinting()Z
    .registers 3

    .line 433
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 434
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 435
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocumentProxy;->scaleForPrinting()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 436
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist searchPageText(ILjava/lang/String;)Ljava/util/List;
    .registers 16
    .param p1, "pageNum"    # I
    .param p2, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/models/PageMatchBounds;",
            ">;"
        }
    .end annotation

    .line 308
    move-object v9, p2

    const-string v0, "Search query cannot be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 309
    sget-object v10, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v10

    .line 310
    :try_start_9
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 311
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    move-wide v11, v1

    .line 312
    .local v11, "searchStartTime":J
    iget-object v0, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 313
    invoke-virtual {v0, p1, p2}, Landroid/graphics/pdf/PdfDocumentProxy;->searchPageText(ILjava/lang/String;)Landroid/graphics/pdf/models/jni/MatchRects;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/pdf/models/jni/MatchRects;->unflattenToList()Ljava/util/List;

    move-result-object v0

    .line 317
    .local v0, "searchPageTextResult":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/models/PageMatchBounds;>;"
    if-nez p1, :cond_3e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3e

    .line 318
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 319
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v11

    .line 320
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v6, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 323
    invoke-virtual {v6}, Landroid/graphics/pdf/PdfDocumentProxy;->getNumPages()I

    move-result v7

    .line 324
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    .line 318
    const/4 v6, 0x1

    move v5, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/pdf/logging/PdfEventLogger;->logSearchReportedEvent(JIIIII)V

    .line 327
    :cond_3e
    monitor-exit v10

    return-object v0

    .line 328
    .end local v0    # "searchPageTextResult":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/pdf/models/PageMatchBounds;>;"
    .end local v11    # "searchStartTime":J
    :catchall_40
    move-exception v0

    monitor-exit v10
    :try_end_42
    .catchall {:try_start_9 .. :try_end_42} :catchall_40

    throw v0
.end method

.method public blacklist selectPageText(ILandroid/graphics/pdf/models/selection/SelectionBoundary;Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/selection/PageSelection;
    .registers 8
    .param p1, "pageNum"    # I
    .param p2, "start"    # Landroid/graphics/pdf/models/selection/SelectionBoundary;
    .param p3, "stop"    # Landroid/graphics/pdf/models/selection/SelectionBoundary;

    .line 341
    const-string v0, "Start selection boundary cannot be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 342
    const-string v0, "Stop selection boundary cannot be null"

    invoke-static {p3, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 343
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 344
    :try_start_d
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 345
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    .line 347
    invoke-static {p2}, Landroid/graphics/pdf/models/jni/SelectionBoundary;->convert(Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/jni/SelectionBoundary;

    move-result-object v2

    .line 348
    invoke-static {p3}, Landroid/graphics/pdf/models/jni/SelectionBoundary;->convert(Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/jni/SelectionBoundary;

    move-result-object v3

    .line 346
    invoke-virtual {v1, p1, v2, v3}, Landroid/graphics/pdf/PdfDocumentProxy;->selectPageText(ILandroid/graphics/pdf/models/jni/SelectionBoundary;Landroid/graphics/pdf/models/jni/SelectionBoundary;)Landroid/graphics/pdf/models/jni/PageSelection;

    move-result-object v1

    .line 349
    .local v1, "legacyPageSelection":Landroid/graphics/pdf/models/jni/PageSelection;
    if-eqz v1, :cond_2c

    .line 351
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, v3}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(II)V

    .line 355
    invoke-virtual {v1}, Landroid/graphics/pdf/models/jni/PageSelection;->convert()Landroid/graphics/pdf/models/selection/PageSelection;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 357
    :cond_2c
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 358
    .end local v1    # "legacyPageSelection":Landroid/graphics/pdf/models/jni/PageSelection;
    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_d .. :try_end_31} :catchall_2f

    throw v1
.end method

.method public blacklist updatePageAnnotation(IILandroid/graphics/pdf/component/PdfAnnotation;)Z
    .registers 10
    .param p1, "pageNum"    # I
    .param p2, "annotationId"    # I
    .param p3, "annotation"    # Landroid/graphics/pdf/component/PdfAnnotation;

    .line 699
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 700
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 701
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageAnnotationsIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    .line 702
    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIndexForId(I)I

    move-result v1

    .line 703
    .local v1, "annotationIndex":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_48

    .line 707
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1, v1, p3}, Landroid/graphics/pdf/PdfDocumentProxy;->updatePageAnnotation(IILandroid/graphics/pdf/component/PdfAnnotation;)Z

    move-result v2
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_50

    .line 708
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 707
    const/4 v4, 0x3

    if-eqz v2, :cond_33

    .line 714
    nop

    .line 715
    :try_start_25
    invoke-virtual {p3}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/graphics/pdf/PdfProcessor;->getAnnotationApiType(I)I

    move-result v2

    .line 714
    const/4 v5, 0x1

    invoke-virtual {v3, v2, v5, v4}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 718
    monitor-exit v0

    return v5

    .line 708
    :cond_33
    nop

    .line 709
    invoke-virtual {p3}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/graphics/pdf/PdfProcessor;->getAnnotationApiType(I)I

    move-result v2

    .line 708
    const/4 v5, 0x2

    invoke-virtual {v3, v2, v5, v4}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 712
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Update Failed"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotationId":I
    .end local p3    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    throw v2

    .line 704
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotationId":I
    .restart local p3    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    :cond_48
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unknown annotation Id. getPageAnnotations() call never made?"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "annotationId":I
    .end local p3    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    throw v2

    .line 719
    .end local v1    # "annotationIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "annotationId":I
    .restart local p3    # "annotation":Landroid/graphics/pdf/component/PdfAnnotation;
    :catchall_50
    move-exception v1

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_25 .. :try_end_52} :catchall_50

    throw v1
.end method

.method public blacklist updatePageObject(IILandroid/graphics/pdf/component/PdfPageObject;)Z
    .registers 10
    .param p1, "pageNum"    # I
    .param p2, "objectId"    # I
    .param p3, "pageObject"    # Landroid/graphics/pdf/component/PdfPageObject;

    .line 846
    sget-object v0, Landroid/graphics/pdf/PdfProcessor;->sPdfiumLock:Ljava/lang/Object;

    monitor-enter v0

    .line 847
    :try_start_3
    invoke-direct {p0}, Landroid/graphics/pdf/PdfProcessor;->assertPdfDocumentNotNull()V

    .line 848
    iget-object v1, p0, Landroid/graphics/pdf/PdfProcessor;->mPageObjectIdManagerMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/pdf/PdfPageComponentsIdManager;

    invoke-virtual {v1, p2}, Landroid/graphics/pdf/PdfPageComponentsIdManager;->getIndexForId(I)I

    move-result v1

    .line 849
    .local v1, "objectIndex":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_48

    .line 853
    iget-object v2, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfDocument:Landroid/graphics/pdf/PdfDocumentProxy;

    invoke-virtual {v2, p1, v1, p3}, Landroid/graphics/pdf/PdfDocumentProxy;->updatePageObject(IILandroid/graphics/pdf/component/PdfPageObject;)Z

    move-result v2
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_50

    .line 854
    iget-object v3, p0, Landroid/graphics/pdf/PdfProcessor;->mPdfEventLogger:Landroid/graphics/pdf/logging/PdfEventLogger;

    .line 853
    const/4 v4, 0x3

    if-eqz v2, :cond_33

    .line 860
    nop

    .line 861
    :try_start_25
    invoke-virtual {p3}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/graphics/pdf/PdfProcessor;->getPageObjectApiType(I)I

    move-result v2

    .line 860
    const/4 v5, 0x1

    invoke-virtual {v3, v2, v5, v4}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 864
    monitor-exit v0

    return v5

    .line 854
    :cond_33
    nop

    .line 855
    invoke-virtual {p3}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/graphics/pdf/PdfProcessor;->getPageObjectApiType(I)I

    move-result v2

    .line 854
    const/4 v5, 0x2

    invoke-virtual {v3, v2, v5, v4}, Landroid/graphics/pdf/logging/PdfEventLogger;->logPdfApiUsageReportedEvent(III)V

    .line 858
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Update Failed"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "objectId":I
    .end local p3    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    throw v2

    .line 850
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "objectId":I
    .restart local p3    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    :cond_48
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unknown objectId. getPageObjects() call never made?"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .end local p1    # "pageNum":I
    .end local p2    # "objectId":I
    .end local p3    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    throw v2

    .line 865
    .end local v1    # "objectIndex":I
    .restart local p0    # "this":Landroid/graphics/pdf/PdfProcessor;
    .restart local p1    # "pageNum":I
    .restart local p2    # "objectId":I
    .restart local p3    # "pageObject":Landroid/graphics/pdf/component/PdfPageObject;
    :catchall_50
    move-exception v1

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_25 .. :try_end_52} :catchall_50

    throw v1
.end method

.method public blacklist write(Landroid/os/ParcelFileDescriptor;Z)V
    .registers 4
    .param p1, "destination"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "removePasswordProtection"    # Z

    .line 578
    const-string v0, "Destination FD cannot be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 579
    if-eqz p2, :cond_b

    .line 580
    invoke-direct {p0, p1}, Landroid/graphics/pdf/PdfProcessor;->cloneWithoutSecurity(Landroid/os/ParcelFileDescriptor;)V

    goto :goto_e

    .line 582
    :cond_b
    invoke-direct {p0, p1}, Landroid/graphics/pdf/PdfProcessor;->saveAs(Landroid/os/ParcelFileDescriptor;)V

    .line 584
    :goto_e
    return-void
.end method
