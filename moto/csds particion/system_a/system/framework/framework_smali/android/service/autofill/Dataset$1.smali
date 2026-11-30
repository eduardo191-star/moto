.class Landroid/service/autofill/Dataset$1;
.super Ljava/lang/Object;
.source "Dataset.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/service/autofill/Dataset;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/service/autofill/Dataset;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/service/autofill/Dataset;
    .registers 38
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 1416
    move-object/from16 v0, p1

    const-class v1, Landroid/widget/RemoteViews;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/RemoteViews;

    .line 1418
    .local v1, "presentation":Landroid/widget/RemoteViews;
    const-class v3, Landroid/widget/RemoteViews;

    invoke-virtual {v0, v2, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/RemoteViews;

    .line 1420
    .local v3, "dialogPresentation":Landroid/widget/RemoteViews;
    const-class v4, Landroid/service/autofill/InlinePresentation;

    invoke-virtual {v0, v2, v4}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/autofill/InlinePresentation;

    .line 1422
    .local v4, "inlinePresentation":Landroid/service/autofill/InlinePresentation;
    const-class v5, Landroid/service/autofill/InlinePresentation;

    .line 1423
    invoke-virtual {v0, v2, v5}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/service/autofill/InlinePresentation;

    .line 1424
    .local v5, "inlineTooltipPresentation":Landroid/service/autofill/InlinePresentation;
    sget-object v6, Landroid/view/autofill/AutofillId;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1425
    invoke-virtual {v0, v6}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v6

    .line 1426
    .local v6, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/autofill/AutofillId;>;"
    sget-object v7, Landroid/view/autofill/AutofillValue;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1427
    invoke-virtual {v0, v7}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v7

    .line 1428
    .local v7, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/autofill/AutofillValue;>;"
    sget-object v8, Landroid/widget/RemoteViews;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1429
    invoke-virtual {v0, v8}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v8

    .line 1430
    .local v8, "presentations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/widget/RemoteViews;>;"
    sget-object v9, Landroid/widget/RemoteViews;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1431
    invoke-virtual {v0, v9}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v9

    .line 1432
    .local v9, "dialogPresentations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/widget/RemoteViews;>;"
    sget-object v10, Landroid/service/autofill/InlinePresentation;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1433
    invoke-virtual {v0, v10}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v10

    .line 1434
    .local v10, "inlinePresentations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/autofill/InlinePresentation;>;"
    sget-object v11, Landroid/service/autofill/InlinePresentation;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1435
    invoke-virtual {v0, v11}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v11

    .line 1436
    .local v11, "inlineTooltipPresentations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/autofill/InlinePresentation;>;"
    sget-object v12, Landroid/service/autofill/Dataset$DatasetFieldFilter;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1437
    invoke-virtual {v0, v12}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v12

    .line 1438
    .local v12, "filters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/autofill/Dataset$DatasetFieldFilter;>;"
    nop

    .line 1439
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v13

    .line 1440
    .local v13, "autofillDatatypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-class v14, Landroid/content/ClipData;

    invoke-virtual {v0, v2, v14}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/ClipData;

    .line 1442
    .local v14, "fieldContent":Landroid/content/ClipData;
    const-class v15, Landroid/content/IntentSender;

    invoke-virtual {v0, v2, v15}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/IntentSender;

    .line 1444
    .local v15, "authentication":Landroid/content/IntentSender;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1445
    .local v2, "datasetId":Ljava/lang/String;
    move-object/from16 v17, v2

    .end local v2    # "datasetId":Ljava/lang/String;
    .local v17, "datasetId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1446
    .local v2, "eligibleReason":I
    move/from16 v18, v2

    .end local v2    # "eligibleReason":I
    .local v18, "eligibleReason":I
    sget-object v2, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    .line 1452
    .local v2, "credentialFillInIntent":Landroid/content/Intent;
    if-nez v1, :cond_89

    if-nez v4, :cond_89

    if-eqz v3, :cond_7d

    goto :goto_89

    .line 1468
    :cond_7d
    new-instance v19, Landroid/service/autofill/Dataset$Builder;

    invoke-direct/range {v19 .. v19}, Landroid/service/autofill/Dataset$Builder;-><init>()V

    move-object/from16 v20, v3

    move-object/from16 v0, v19

    move-object/from16 v19, v1

    .local v19, "builder":Landroid/service/autofill/Dataset$Builder;
    goto :goto_b8

    .line 1453
    .end local v19    # "builder":Landroid/service/autofill/Dataset$Builder;
    :cond_89
    :goto_89
    new-instance v19, Landroid/service/autofill/Presentations$Builder;

    invoke-direct/range {v19 .. v19}, Landroid/service/autofill/Presentations$Builder;-><init>()V

    move-object/from16 v20, v19

    .line 1454
    .local v20, "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    if-eqz v1, :cond_98

    .line 1455
    move-object/from16 v0, v20

    .end local v20    # "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    .local v0, "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    invoke-virtual {v0, v1}, Landroid/service/autofill/Presentations$Builder;->setMenuPresentation(Landroid/widget/RemoteViews;)Landroid/service/autofill/Presentations$Builder;

    goto :goto_9a

    .line 1454
    .end local v0    # "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    .restart local v20    # "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    :cond_98
    move-object/from16 v0, v20

    .line 1457
    .end local v20    # "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    .restart local v0    # "presentationsBuilder":Landroid/service/autofill/Presentations$Builder;
    :goto_9a
    if-eqz v4, :cond_9f

    .line 1458
    invoke-virtual {v0, v4}, Landroid/service/autofill/Presentations$Builder;->setInlinePresentation(Landroid/service/autofill/InlinePresentation;)Landroid/service/autofill/Presentations$Builder;

    .line 1460
    :cond_9f
    if-eqz v5, :cond_a4

    .line 1461
    invoke-virtual {v0, v5}, Landroid/service/autofill/Presentations$Builder;->setInlineTooltipPresentation(Landroid/service/autofill/InlinePresentation;)Landroid/service/autofill/Presentations$Builder;

    .line 1463
    :cond_a4
    if-eqz v3, :cond_a9

    .line 1464
    invoke-virtual {v0, v3}, Landroid/service/autofill/Presentations$Builder;->setDialogPresentation(Landroid/widget/RemoteViews;)Landroid/service/autofill/Presentations$Builder;

    .line 1466
    :cond_a9
    move-object/from16 v19, v1

    .end local v1    # "presentation":Landroid/widget/RemoteViews;
    .local v19, "presentation":Landroid/widget/RemoteViews;
    new-instance v1, Landroid/service/autofill/Dataset$Builder;

    move-object/from16 v20, v3

    .end local v3    # "dialogPresentation":Landroid/widget/RemoteViews;
    .local v20, "dialogPresentation":Landroid/widget/RemoteViews;
    invoke-virtual {v0}, Landroid/service/autofill/Presentations$Builder;->build()Landroid/service/autofill/Presentations;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/service/autofill/Dataset$Builder;-><init>(Landroid/service/autofill/Presentations;)V

    move-object v0, v1

    .line 1467
    .local v0, "builder":Landroid/service/autofill/Dataset$Builder;
    nop

    .line 1471
    :goto_b8
    if-eqz v14, :cond_c4

    .line 1472
    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/autofill/AutofillId;

    invoke-virtual {v0, v1, v14}, Landroid/service/autofill/Dataset$Builder;->setContent(Landroid/view/autofill/AutofillId;Landroid/content/ClipData;)Landroid/service/autofill/Dataset$Builder;

    .line 1474
    :cond_c4
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1475
    .local v1, "inlinePresentationsSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_c9
    move-object/from16 v30, v4

    .end local v4    # "inlinePresentation":Landroid/service/autofill/InlinePresentation;
    .local v30, "inlinePresentation":Landroid/service/autofill/InlinePresentation;
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_12f

    .line 1476
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/autofill/AutofillId;

    .line 1477
    .local v4, "id":Landroid/view/autofill/AutofillId;
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v31, v21

    check-cast v31, Ljava/lang/String;

    .line 1478
    .local v31, "datatype":Ljava/lang/String;
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v32, v21

    check-cast v32, Landroid/view/autofill/AutofillValue;

    .line 1479
    .local v32, "value":Landroid/view/autofill/AutofillValue;
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v33, v21

    check-cast v33, Landroid/widget/RemoteViews;

    .line 1480
    .local v33, "fieldPresentation":Landroid/widget/RemoteViews;
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v34, v21

    check-cast v34, Landroid/widget/RemoteViews;

    .line 1482
    .local v34, "fieldDialogPresentation":Landroid/widget/RemoteViews;
    if-ge v3, v1, :cond_102

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/service/autofill/InlinePresentation;

    move-object/from16 v26, v21

    goto :goto_104

    :cond_102
    const/16 v26, 0x0

    .line 1484
    .local v26, "fieldInlinePresentation":Landroid/service/autofill/InlinePresentation;
    :goto_104
    if-ge v3, v1, :cond_10f

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/service/autofill/InlinePresentation;

    move-object/from16 v27, v21

    goto :goto_111

    :cond_10f
    const/16 v27, 0x0

    .line 1485
    .local v27, "fieldInlineTooltipPresentation":Landroid/service/autofill/InlinePresentation;
    :goto_111
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v35, v21

    check-cast v35, Landroid/service/autofill/Dataset$DatasetFieldFilter;

    .line 1486
    .local v35, "filter":Landroid/service/autofill/Dataset$DatasetFieldFilter;
    move-object/from16 v21, v0

    move-object/from16 v22, v4

    move-object/from16 v23, v31

    move-object/from16 v24, v32

    move-object/from16 v25, v33

    move-object/from16 v28, v35

    move-object/from16 v29, v34

    invoke-static/range {v21 .. v29}, Landroid/service/autofill/Dataset$Builder;->-$$Nest$mcreateFromParcel(Landroid/service/autofill/Dataset$Builder;Landroid/view/autofill/AutofillId;Ljava/lang/String;Landroid/view/autofill/AutofillValue;Landroid/widget/RemoteViews;Landroid/service/autofill/InlinePresentation;Landroid/service/autofill/InlinePresentation;Landroid/service/autofill/Dataset$DatasetFieldFilter;Landroid/widget/RemoteViews;)V

    .line 1475
    .end local v4    # "id":Landroid/view/autofill/AutofillId;
    .end local v26    # "fieldInlinePresentation":Landroid/service/autofill/InlinePresentation;
    .end local v27    # "fieldInlineTooltipPresentation":Landroid/service/autofill/InlinePresentation;
    .end local v31    # "datatype":Ljava/lang/String;
    .end local v32    # "value":Landroid/view/autofill/AutofillValue;
    .end local v33    # "fieldPresentation":Landroid/widget/RemoteViews;
    .end local v34    # "fieldDialogPresentation":Landroid/widget/RemoteViews;
    .end local v35    # "filter":Landroid/service/autofill/Dataset$DatasetFieldFilter;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, v30

    goto :goto_c9

    .line 1490
    .end local v3    # "i":I
    :cond_12f
    invoke-virtual {v0, v15}, Landroid/service/autofill/Dataset$Builder;->setAuthentication(Landroid/content/IntentSender;)Landroid/service/autofill/Dataset$Builder;

    .line 1491
    invoke-virtual {v0, v2}, Landroid/service/autofill/Dataset$Builder;->setCredentialFillInIntent(Landroid/content/Intent;)Landroid/service/autofill/Dataset$Builder;

    .line 1492
    move-object/from16 v3, v17

    .end local v17    # "datasetId":Ljava/lang/String;
    .local v3, "datasetId":Ljava/lang/String;
    invoke-virtual {v0, v3}, Landroid/service/autofill/Dataset$Builder;->setId(Ljava/lang/String;)Landroid/service/autofill/Dataset$Builder;

    .line 1493
    invoke-virtual {v0}, Landroid/service/autofill/Dataset$Builder;->build()Landroid/service/autofill/Dataset;

    move-result-object v4

    .line 1494
    .local v4, "dataset":Landroid/service/autofill/Dataset;
    move-object/from16 v16, v0

    move/from16 v0, v18

    .end local v18    # "eligibleReason":I
    .local v0, "eligibleReason":I
    .local v16, "builder":Landroid/service/autofill/Dataset$Builder;
    invoke-static {v4, v0}, Landroid/service/autofill/Dataset;->-$$Nest$fputmEligibleReason(Landroid/service/autofill/Dataset;I)V

    .line 1495
    return-object v4
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1413
    invoke-virtual {p0, p1}, Landroid/service/autofill/Dataset$1;->createFromParcel(Landroid/os/Parcel;)Landroid/service/autofill/Dataset;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/service/autofill/Dataset;
    .registers 3
    .param p1, "size"    # I

    .line 1500
    new-array v0, p1, [Landroid/service/autofill/Dataset;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1413
    invoke-virtual {p0, p1}, Landroid/service/autofill/Dataset$1;->newArray(I)[Landroid/service/autofill/Dataset;

    move-result-object p1

    return-object p1
.end method
