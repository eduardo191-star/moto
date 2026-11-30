.class public final Landroid/graphics/pdf/PdfRenderer$Page;
.super Ljava/lang/Object;
.source "PdfRenderer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/graphics/pdf/PdfRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Page"
.end annotation


# static fields
.field public static final whitelist RENDER_MODE_FOR_DISPLAY:I = 0x1

.field public static final whitelist RENDER_MODE_FOR_PRINT:I = 0x2


# instance fields
.field private final blacklist mCloseGuard:Landroid/util/CloseGuard;

.field private final greylist-max-o mHeight:I

.field private greylist-max-o mIndex:I

.field private final greylist-max-o mWidth:I

.field final synthetic blacklist this$0:Landroid/graphics/pdf/PdfRenderer;


# direct methods
.method private constructor blacklist <init>(Landroid/graphics/pdf/PdfRenderer;I)V
    .registers 5
    .param p1, "this$0"    # Landroid/graphics/pdf/PdfRenderer;
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 470
    iput-object p1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 465
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mCloseGuard:Landroid/util/CloseGuard;

    .line 471
    iput p2, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    .line 472
    invoke-static {p1}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->retainPage(I)V

    .line 473
    invoke-static {p1}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageWidth(I)I

    move-result v0

    iput v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mWidth:I

    .line 474
    invoke-static {p1}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageHeight(I)I

    move-result v0

    iput v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mHeight:I

    .line 476
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 477
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/graphics/pdf/PdfRenderer;ILandroid/graphics/pdf/PdfRenderer-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/graphics/pdf/PdfRenderer$Page;-><init>(Landroid/graphics/pdf/PdfRenderer;I)V

    return-void
.end method

.method private greylist-max-o doClose()V
    .registers 4

    .line 1073
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1a

    .line 1074
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v2, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v2}, Landroid/graphics/pdf/PdfProcessor;->releasePage(I)V

    .line 1075
    iput v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    .line 1078
    :cond_1a
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->close()V

    .line 1079
    return-void
.end method

.method private blacklist throwIfDocumentOrPageClosed()V
    .registers 2

    .line 1082
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$mthrowIfDocumentClosed(Landroid/graphics/pdf/PdfRenderer;)V

    .line 1083
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfPageClosed()V

    .line 1084
    return-void
.end method

.method private blacklist throwIfPageClosed()V
    .registers 3

    .line 1087
    iget v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    .line 1090
    return-void

    .line 1088
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Page already closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist addPageAnnotation(Landroid/graphics/pdf/component/PdfAnnotation;)I
    .registers 4
    .param p1, "annotation"    # Landroid/graphics/pdf/component/PdfAnnotation;

    .line 841
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 842
    const-string v0, "Annotation should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 843
    nop

    .line 844
    invoke-virtual {p1}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 843
    :goto_12
    const-string v1, "Annotation should be of valid type"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 846
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->addPageAnnotation(ILandroid/graphics/pdf/component/PdfAnnotation;)I

    move-result v0

    return v0
.end method

.method public whitelist addPageObject(Landroid/graphics/pdf/component/PdfPageObject;)I
    .registers 4
    .param p1, "pageObject"    # Landroid/graphics/pdf/component/PdfPageObject;

    .line 982
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 983
    const-string v0, "PdfPageObject should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 984
    nop

    .line 985
    invoke-virtual {p1}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/pdf/component/PdfPageObjectType;->isValidType(I)Z

    move-result v0

    .line 984
    const-string v1, "PageObject should be of valid type"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 987
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->addPageObject(ILandroid/graphics/pdf/component/PdfPageObject;)I

    move-result v0

    return v0
.end method

.method public whitelist applyEdit(Landroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .registers 4
    .param p1, "editRecord"    # Landroid/graphics/pdf/models/FormEditRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/pdf/models/FormEditRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 793
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 794
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->applyEdit(ILandroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api close()V
    .registers 1

    .line 1054
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 1055
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->doClose()V

    .line 1056
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1062
    :try_start_0
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 1063
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 1066
    :cond_9
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->doClose()V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_11

    .line 1068
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1069
    nop

    .line 1070
    return-void

    .line 1068
    :catchall_11
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1069
    throw v0
.end method

.method public whitelist getFormWidgetInfoAtIndex(I)Landroid/graphics/pdf/models/FormWidgetInfo;
    .registers 4
    .param p1, "widgetIndex"    # I

    .line 748
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 749
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->getFormWidgetInfoAtIndex(II)Landroid/graphics/pdf/models/FormWidgetInfo;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFormWidgetInfoAtPosition(II)Landroid/graphics/pdf/models/FormWidgetInfo;
    .registers 5
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 763
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 764
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->getFormWidgetInfoAtPosition(III)Landroid/graphics/pdf/models/FormWidgetInfo;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFormWidgetInfos()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/models/FormWidgetInfo;",
            ">;"
        }
    .end annotation

    .line 716
    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-virtual {p0, v0}, Landroid/graphics/pdf/PdfRenderer$Page;->getFormWidgetInfos([I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFormWidgetInfos([I)Ljava/util/List;
    .registers 4
    .param p1, "types"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/models/FormWidgetInfo;",
            ">;"
        }
    .end annotation

    .line 730
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 731
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->getFormWidgetInfos(I[I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getGotoLinks()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageGotoLinkContent;",
            ">;"
        }
    .end annotation

    .line 703
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 704
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageGotoLinks(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getHeight()I
    .registers 2

    .line 515
    iget v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mHeight:I

    return v0
.end method

.method public whitelist getImageContents()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageImageContent;",
            ">;"
        }
    .end annotation

    .line 626
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 627
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageImageContents(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getIndex()I
    .registers 2

    .line 487
    iget v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    return v0
.end method

.method public whitelist getLinkContents()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageLinkContent;",
            ">;"
        }
    .end annotation

    .line 687
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 688
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageLinkContents(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getPageAnnotations()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfAnnotation;",
            ">;>;"
        }
    .end annotation

    .line 816
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 817
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageAnnotations(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getPageObjects()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfPageObject;",
            ">;>;"
        }
    .end annotation

    .line 927
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 928
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageObjects(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getTextContents()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/content/PdfPageTextContent;",
            ">;"
        }
    .end annotation

    .line 609
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 610
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfProcessor;->getPageTextContents(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getTopPageObjectAtPosition(Landroid/graphics/PointF;[I)Landroid/util/Pair;
    .registers 5
    .param p1, "point"    # Landroid/graphics/PointF;
    .param p2, "types"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "[I)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/pdf/component/PdfPageObject;",
            ">;"
        }
    .end annotation

    .line 957
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 958
    const-string v0, "Argument point cannot be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 959
    const-string v0, "Argument types cannot be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 960
    invoke-static {p2}, Landroid/graphics/pdf/utils/Preconditions;->checkValidPageObjectTypes([I)V

    .line 961
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->getTopPageObjectAtPosition(ILandroid/graphics/PointF;[I)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getWidth()I
    .registers 2

    .line 501
    iget v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mWidth:I

    return v0
.end method

.method public whitelist removePageAnnotation(I)V
    .registers 4
    .param p1, "annotationId"    # I

    .line 866
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 867
    if-ltz p1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "Annotation id should be non-negative"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 869
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->removePageAnnotation(II)V

    .line 870
    return-void
.end method

.method public whitelist removePageObject(I)V
    .registers 4
    .param p1, "objectId"    # I

    .line 1040
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 1041
    if-ltz p1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "Page object id should be greater than equal to 0"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 1043
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->removePageObject(II)V

    .line 1044
    return-void
.end method

.method public whitelist render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V
    .registers 14
    .param p1, "destination"    # Landroid/graphics/Bitmap;
    .param p2, "destClip"    # Landroid/graphics/Rect;
    .param p3, "transform"    # Landroid/graphics/Matrix;
    .param p4, "renderMode"    # I

    .line 553
    const-wide/32 v0, 0x1498e613

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v8

    .line 554
    .local v8, "renderFormFields":Z
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v2

    iget v3, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    new-instance v0, Landroid/graphics/pdf/RenderParams$Builder;

    invoke-direct {v0, p4}, Landroid/graphics/pdf/RenderParams$Builder;-><init>(I)V

    .line 555
    invoke-virtual {v0}, Landroid/graphics/pdf/RenderParams$Builder;->build()Landroid/graphics/pdf/RenderParams;

    move-result-object v7

    .line 554
    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    .end local p1    # "destination":Landroid/graphics/Bitmap;
    .end local p2    # "destClip":Landroid/graphics/Rect;
    .end local p3    # "transform":Landroid/graphics/Matrix;
    .local v4, "destination":Landroid/graphics/Bitmap;
    .local v5, "destClip":Landroid/graphics/Rect;
    .local v6, "transform":Landroid/graphics/Matrix;
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/pdf/PdfProcessor;->renderPage(ILandroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/pdf/RenderParams;Z)V

    .line 556
    return-void
.end method

.method public whitelist render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/pdf/RenderParams;)V
    .registers 14
    .param p1, "destination"    # Landroid/graphics/Bitmap;
    .param p2, "destClip"    # Landroid/graphics/Rect;
    .param p3, "transform"    # Landroid/graphics/Matrix;
    .param p4, "params"    # Landroid/graphics/pdf/RenderParams;

    .line 581
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 586
    invoke-virtual {p4}, Landroid/graphics/pdf/RenderParams;->getRenderFormContentMode()I

    move-result v0

    .line 587
    .local v0, "renderFormFieldsMode":I
    const/4 v1, 0x0

    .line 588
    .local v1, "renderFormFields":Z
    const/4 v2, 0x3

    if-ne v0, v2, :cond_14

    .line 589
    const-wide/32 v2, 0x1498e613

    invoke-static {v2, v3}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v1

    move v8, v1

    goto :goto_1b

    .line 590
    :cond_14
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1a

    .line 591
    const/4 v1, 0x1

    move v8, v1

    goto :goto_1b

    .line 590
    :cond_1a
    move v8, v1

    .line 593
    .end local v1    # "renderFormFields":Z
    .local v8, "renderFormFields":Z
    :goto_1b
    iget-object v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v1}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v2

    iget v3, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    .end local p1    # "destination":Landroid/graphics/Bitmap;
    .end local p2    # "destClip":Landroid/graphics/Rect;
    .end local p3    # "transform":Landroid/graphics/Matrix;
    .end local p4    # "params":Landroid/graphics/pdf/RenderParams;
    .local v4, "destination":Landroid/graphics/Bitmap;
    .local v5, "destClip":Landroid/graphics/Rect;
    .local v6, "transform":Landroid/graphics/Matrix;
    .local v7, "params":Landroid/graphics/pdf/RenderParams;
    invoke-virtual/range {v2 .. v8}, Landroid/graphics/pdf/PdfProcessor;->renderPage(ILandroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/pdf/RenderParams;Z)V

    .line 595
    return-void
.end method

.method public whitelist searchText(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/pdf/models/PageMatchBounds;",
            ">;"
        }
    .end annotation

    .line 647
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 648
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/pdf/PdfProcessor;->searchPageText(ILjava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist selectContent(Landroid/graphics/pdf/models/selection/SelectionBoundary;Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/selection/PageSelection;
    .registers 5
    .param p1, "start"    # Landroid/graphics/pdf/models/selection/SelectionBoundary;
    .param p2, "stop"    # Landroid/graphics/pdf/models/selection/SelectionBoundary;

    .line 673
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 674
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->selectPageText(ILandroid/graphics/pdf/models/selection/SelectionBoundary;Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/selection/PageSelection;

    move-result-object v0

    return-object v0
.end method

.method public whitelist updatePageAnnotation(ILandroid/graphics/pdf/component/PdfAnnotation;)Z
    .registers 7
    .param p1, "annotationId"    # I
    .param p2, "annotation"    # Landroid/graphics/pdf/component/PdfAnnotation;

    .line 898
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 899
    const-string v0, "PdfAnnotation should not be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 900
    nop

    .line 901
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfAnnotation;->getPdfAnnotationType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    move v0, v1

    goto :goto_14

    :cond_13
    move v0, v2

    .line 900
    :goto_14
    const-string v3, "Annotation should be of valid type"

    invoke-static {v0, v3}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 903
    if-ltz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v2

    :goto_1d
    const-string v0, "Annotation Id should be non-negative"

    invoke-static {v1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 905
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->updatePageAnnotation(IILandroid/graphics/pdf/component/PdfAnnotation;)Z

    move-result v0

    return v0
.end method

.method public whitelist updatePageObject(ILandroid/graphics/pdf/component/PdfPageObject;)Z
    .registers 5
    .param p1, "objectId"    # I
    .param p2, "pageObject"    # Landroid/graphics/pdf/component/PdfPageObject;

    .line 1016
    invoke-direct {p0}, Landroid/graphics/pdf/PdfRenderer$Page;->throwIfDocumentOrPageClosed()V

    .line 1017
    const-string v0, "PdfPageObject should not be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1018
    nop

    .line 1019
    invoke-virtual {p2}, Landroid/graphics/pdf/component/PdfPageObject;->getPdfObjectType()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/pdf/component/PdfPageObjectType;->isValidType(I)Z

    move-result v0

    .line 1018
    const-string v1, "PageObject should be of valid type"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 1021
    if-ltz p1, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    const-string v1, "Page object id should be greater than equal to 0"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 1023
    iget-object v0, p0, Landroid/graphics/pdf/PdfRenderer$Page;->this$0:Landroid/graphics/pdf/PdfRenderer;

    invoke-static {v0}, Landroid/graphics/pdf/PdfRenderer;->-$$Nest$fgetmPdfProcessor(Landroid/graphics/pdf/PdfRenderer;)Landroid/graphics/pdf/PdfProcessor;

    move-result-object v0

    iget v1, p0, Landroid/graphics/pdf/PdfRenderer$Page;->mIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/graphics/pdf/PdfProcessor;->updatePageObject(IILandroid/graphics/pdf/component/PdfPageObject;)Z

    move-result v0

    return v0
.end method
