.class public final Landroid/view/inputmethod/InputMethodInfo;
.super Ljava/lang/Object;
.source "InputMethodInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;,
        Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    }
.end annotation


# static fields
.field public static final blacklist ACTION_IME_LANGUAGE_SETTINGS:Ljava/lang/String; = "android.view.inputmethod.action.IME_LANGUAGE_SETTINGS"

.field public static final whitelist ACTION_STYLUS_HANDWRITING_SETTINGS:Ljava/lang/String; = "android.view.inputmethod.action.STYLUS_HANDWRITING_SETTINGS"

.field public static final blacklist COMPONENT_NAME_MAX_LENGTH:I = 0x3e8

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MAX_IMES_PER_PACKAGE:I = 0x14

.field private static final blacklist MAX_METADATA_SIZE_BYTES:I = 0x32000

.field static final greylist-max-o TAG:Ljava/lang/String; = "InputMethodInfo"


# instance fields
.field private final greylist-max-o mForceDefault:Z

.field private final blacklist mHandledConfigChanges:I

.field final greylist-max-o mId:Ljava/lang/String;

.field private final blacklist mInlineSuggestionsEnabled:Z

.field private final greylist-max-o mIsAuxIme:Z

.field final greylist-max-o mIsDefaultResId:I

.field final blacklist mIsVirtualDeviceOnly:Z

.field final greylist-max-o mIsVrOnly:Z

.field private final blacklist mLanguageSettingsActivityName:Ljava/lang/String;

.field final greylist-max-o mService:Landroid/content/pm/ResolveInfo;

.field final greylist-max-o mSettingsActivityName:Ljava/lang/String;

.field private final blacklist mShowInInputMethodPicker:Z

.field private final blacklist mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

.field private final greylist mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

.field private final blacklist mSupportsConnectionlessStylusHandwriting:Z

.field private final blacklist mSupportsInlineSuggestionsWithTouchExploration:Z

.field private final blacklist mSupportsStylusHandwriting:Z

.field private final greylist-max-o mSupportsSwitchingToNextInputMethod:Z

.field private final blacklist mSuppressesSpellChecker:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1123
    new-instance v0, Landroid/view/inputmethod/InputMethodInfo$1;

    invoke-direct {v0}, Landroid/view/inputmethod/InputMethodInfo$1;-><init>()V

    sput-object v0, Landroid/view/inputmethod/InputMethodInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/content/pm/ResolveInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;Ljava/util/List;)V

    .line 262
    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;Ljava/util/List;)V
    .registers 43
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/content/pm/ResolveInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/ResolveInfo;",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    .local p3, "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 276
    iput-object v2, v1, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    .line 277
    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 278
    .local v4, "si":Landroid/content/pm/ServiceInfo;
    invoke-static/range {p2 .. p2}, Landroid/view/inputmethod/InputMethodInfo;->computeId(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    .line 279
    const/4 v5, 0x1

    .line 280
    .local v5, "isAuxIme":Z
    const/4 v6, 0x0

    .line 281
    .local v6, "supportsSwitchingToNextInputMethod":Z
    const/4 v7, 0x0

    .line 282
    .local v7, "inlineSuggestionsEnabled":Z
    const/4 v8, 0x0

    .line 283
    .local v8, "supportsInlineSuggestionsWithTouchExploration":Z
    const/4 v9, 0x0

    .line 284
    .local v9, "suppressesSpellChecker":Z
    const/4 v10, 0x1

    .line 285
    .local v10, "showInInputMethodPicker":Z
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    .line 287
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    .line 288
    .local v11, "pm":Landroid/content/pm/PackageManager;
    const/4 v12, 0x0

    .line 289
    .local v12, "settingsActivityComponent":Ljava/lang/String;
    const/4 v13, 0x0

    .line 290
    .local v13, "languageSettingsActivityComponent":Ljava/lang/String;
    const/4 v14, 0x0

    .line 293
    .local v14, "stylusHandwritingSettingsActivity":Ljava/lang/String;
    const/4 v15, 0x0

    .line 295
    .local v15, "isDefaultResId":I
    const/16 v16, 0x0

    .line 296
    .local v16, "parser":Landroid/content/res/XmlResourceParser;
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v17

    .line 298
    .local v18, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :try_start_2d
    iget-object v0, v4, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v11, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v0

    move-object/from16 v19, v0

    .line 299
    .local v19, "res":Landroid/content/res/Resources;
    move-object/from16 v2, v19

    .end local v19    # "res":Landroid/content/res/Resources;
    .local v2, "res":Landroid/content/res/Resources;
    invoke-static {v4, v2}, Landroid/view/inputmethod/InputMethodInfo;->validateXmlMetaData(Landroid/content/pm/ServiceInfo;Landroid/content/res/Resources;)V

    .line 300
    const-string v0, "android.view.im"

    invoke-virtual {v4, v11, v0}, Landroid/content/pm/ServiceInfo;->loadXmlMetaData(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    move-object/from16 v16, v0

    .line 301
    if-eqz v16, :cond_405

    .line 306
    invoke-static/range {v16 .. v16}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v0

    move-object/from16 v19, v0

    .line 309
    .local v19, "attrs":Landroid/util/AttributeSet;
    :goto_4a
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0
    :try_end_4e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2d .. :try_end_4e} :catch_439
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2d .. :try_end_4e} :catch_439
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_4e} :catch_439
    .catchall {:try_start_2d .. :try_end_4e} :catchall_42b

    move/from16 v20, v0

    move/from16 v21, v5

    .end local v5    # "isAuxIme":Z
    .local v20, "type":I
    .local v21, "isAuxIme":Z
    const/4 v5, 0x1

    if-eq v0, v5, :cond_5d

    move/from16 v5, v20

    const/4 v0, 0x2

    .end local v20    # "type":I
    .local v5, "type":I
    if-eq v5, v0, :cond_5f

    move/from16 v5, v21

    goto :goto_4a

    .end local v5    # "type":I
    .restart local v20    # "type":I
    :cond_5d
    move/from16 v5, v20

    .line 313
    .end local v20    # "type":I
    .restart local v5    # "type":I
    :cond_5f
    :try_start_5f
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v0

    .line 314
    .local v22, "nodeName":Ljava/lang/String;
    const-string v0, "input-method"

    move/from16 v23, v5

    move-object/from16 v5, v22

    .end local v22    # "nodeName":Ljava/lang/String;
    .local v5, "nodeName":Ljava/lang/String;
    .local v23, "type":I
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d0

    .line 319
    new-instance v0, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    invoke-direct {v0}, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;-><init>()V

    move-object/from16 v22, v0

    .line 320
    .local v22, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    sget-object v0, Lcom/android/internal/R$styleable;->InputMethod:[I

    .line 321
    move-object/from16 v24, v5

    move-object/from16 v5, v19

    .end local v19    # "attrs":Landroid/util/AttributeSet;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v24, "nodeName":Ljava/lang/String;
    invoke-virtual {v2, v5, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0
    :try_end_82
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5f .. :try_end_82} :catch_3f7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_5f .. :try_end_82} :catch_3f7
    .catch Ljava/lang/NumberFormatException; {:try_start_5f .. :try_end_82} :catch_3f7
    .catchall {:try_start_5f .. :try_end_82} :catchall_3e8

    .line 320
    move/from16 v19, v6

    move-object/from16 v6, v22

    .end local v22    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v19, "supportsSwitchingToNextInputMethod":Z
    :try_start_86
    invoke-static {v0, v6}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->createForMethod(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;)Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;

    move-result-object v0
    :try_end_8a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_86 .. :try_end_8a} :catch_3c3
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_86 .. :try_end_8a} :catch_3c3
    .catch Ljava/lang/NumberFormatException; {:try_start_86 .. :try_end_8a} :catch_3c3
    .catchall {:try_start_86 .. :try_end_8a} :catchall_3b6

    move-object/from16 v22, v0

    .line 323
    .local v22, "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    move/from16 v25, v7

    move-object/from16 v7, v22

    const/4 v0, 0x2

    .end local v22    # "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .local v7, "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .local v25, "inlineSuggestionsEnabled":Z
    :try_start_91
    invoke-virtual {v7, v0}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v12, v22

    .line 325
    invoke-static {}, Landroid/view/inputmethod/Flags;->imeSwitcherRevamp()Z

    move-result v0
    :try_end_9b
    .catchall {:try_start_91 .. :try_end_9b} :catchall_388

    if-eqz v0, :cond_b7

    .line 326
    const/16 v0, 0xe

    :try_start_9f
    invoke-virtual {v7, v0}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_a3
    .catchall {:try_start_9f .. :try_end_a3} :catchall_a5

    move-object v13, v0

    goto :goto_b7

    .line 320
    :catchall_a5
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v5, v25

    move-object v11, v0

    goto/16 :goto_39a

    .line 329
    :cond_b7
    :goto_b7
    const/4 v0, 0x4

    move/from16 v22, v8

    const/4 v8, 0x0

    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .local v22, "supportsInlineSuggestionsWithTouchExploration":Z
    :try_start_bb
    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v17

    move/from16 v26, v17

    .line 331
    .local v26, "isVrOnly":Z
    const/16 v0, 0xb

    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v27

    move/from16 v28, v27

    .line 333
    .local v28, "isVirtualDeviceOnly":Z
    const/4 v0, 0x1

    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getResourceId(II)I

    move-result v20

    const/4 v0, 0x4

    move/from16 v15, v20

    .line 335
    const/4 v0, 0x3

    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v29
    :try_end_d6
    .catchall {:try_start_bb .. :try_end_d6} :catchall_375

    move/from16 v19, v29

    .line 339
    const/4 v0, 0x5

    :try_start_d9
    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v30
    :try_end_dd
    .catchall {:try_start_d9 .. :try_end_dd} :catchall_362

    move/from16 v25, v30

    .line 342
    const/16 v0, 0x9

    :try_start_e1
    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v31
    :try_end_e5
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_34f

    move/from16 v22, v31

    .line 345
    const/4 v0, 0x6

    :try_start_e8
    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v32

    move/from16 v9, v32

    .line 347
    const/4 v0, 0x7

    const/4 v8, 0x1

    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v17

    move/from16 v10, v17

    .line 349
    const/4 v8, 0x0

    invoke-virtual {v7, v8, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getInt(II)I

    move-result v0

    iput v0, v1, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I
    :try_end_fd
    .catchall {:try_start_e8 .. :try_end_fd} :catchall_33c

    .line 351
    const/16 v0, 0x8

    move-object/from16 v34, v11

    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .local v34, "pm":Landroid/content/pm/PackageManager;
    :try_start_101
    invoke-virtual {v7, v0, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v11

    iput-boolean v11, v1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    .line 354
    const/16 v11, 0xc

    invoke-virtual {v7, v11, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v11

    iput-boolean v11, v1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    .line 357
    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v11
    :try_end_115
    .catchall {:try_start_101 .. :try_end_115} :catchall_32a

    move-object v14, v11

    .line 360
    if-eqz v7, :cond_132

    :try_start_118
    invoke-virtual {v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->close()V
    :try_end_11b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_118 .. :try_end_11b} :catch_127
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_118 .. :try_end_11b} :catch_127
    .catch Ljava/lang/NumberFormatException; {:try_start_118 .. :try_end_11b} :catch_127
    .catchall {:try_start_118 .. :try_end_11b} :catchall_11c

    goto :goto_132

    .line 419
    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v6    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .end local v7    # "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .end local v23    # "type":I
    .end local v24    # "nodeName":Ljava/lang/String;
    .end local v26    # "isVrOnly":Z
    .end local v28    # "isVirtualDeviceOnly":Z
    :catchall_11c
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    goto/16 :goto_462

    .line 415
    :catch_127
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    goto/16 :goto_446

    .line 362
    .restart local v2    # "res":Landroid/content/res/Resources;
    .restart local v5    # "attrs":Landroid/util/AttributeSet;
    .restart local v6    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v23    # "type":I
    .restart local v24    # "nodeName":Ljava/lang/String;
    .restart local v26    # "isVrOnly":Z
    .restart local v28    # "isVirtualDeviceOnly":Z
    :cond_132
    :goto_132
    :try_start_132
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v7

    .line 364
    .local v7, "depth":I
    :goto_136
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v11
    :try_end_13a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_132 .. :try_end_13a} :catch_31c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_132 .. :try_end_13a} :catch_31c
    .catch Ljava/lang/NumberFormatException; {:try_start_132 .. :try_end_13a} :catch_31c
    .catchall {:try_start_132 .. :try_end_13a} :catchall_30e

    move/from16 v35, v11

    const/4 v0, 0x3

    .end local v23    # "type":I
    .local v35, "type":I
    if-ne v11, v0, :cond_14a

    :try_start_13f
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0
    :try_end_143
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13f .. :try_end_143} :catch_127
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_13f .. :try_end_143} :catch_127
    .catch Ljava/lang/NumberFormatException; {:try_start_13f .. :try_end_143} :catch_127
    .catchall {:try_start_13f .. :try_end_143} :catchall_11c

    if-le v0, v7, :cond_146

    goto :goto_14a

    :cond_146
    move-object/from16 v6, v18

    goto/16 :goto_28c

    :cond_14a
    :goto_14a
    move/from16 v11, v35

    const/4 v0, 0x1

    .end local v35    # "type":I
    .local v11, "type":I
    if-eq v11, v0, :cond_282

    .line 366
    const/4 v0, 0x2

    if-eq v11, v0, :cond_157

    .line 367
    move/from16 v23, v11

    const/16 v0, 0x8

    goto :goto_136

    .line 369
    :cond_157
    :try_start_157
    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v23, v0

    .line 370
    .end local v24    # "nodeName":Ljava/lang/String;
    .local v23, "nodeName":Ljava/lang/String;
    const-string/jumbo v0, "subtype"

    move-object/from16 v8, v23

    .end local v23    # "nodeName":Ljava/lang/String;
    .local v8, "nodeName":Ljava/lang/String;
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25a

    .line 376
    sget-object v0, Lcom/android/internal/R$styleable;->InputMethod_Subtype:[I

    .line 377
    invoke-virtual {v2, v5, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 376
    invoke-static {v0, v6}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->createForSubtype(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;)Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;

    move-result-object v0
    :try_end_172
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_157 .. :try_end_172} :catch_277
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_157 .. :try_end_172} :catch_277
    .catch Ljava/lang/NumberFormatException; {:try_start_157 .. :try_end_172} :catch_277
    .catchall {:try_start_157 .. :try_end_172} :catchall_26c

    move-object/from16 v23, v0

    .line 380
    .local v23, "a":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    move-object/from16 v36, v2

    move-object/from16 v2, v23

    const/16 v0, 0xa

    .end local v23    # "a":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .local v2, "a":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .local v36, "res":Landroid/content/res/Resources;
    :try_start_17a
    invoke-virtual {v2, v0}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v24, v23

    .line 382
    .local v24, "pkLanguageTag":Ljava/lang/String;
    const/16 v0, 0xb

    invoke-virtual {v2, v0}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v23

    .line 384
    .local v23, "pkLayoutType":Ljava/lang/String;
    new-instance v0, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    invoke-direct {v0}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;-><init>()V
    :try_end_18b
    .catchall {:try_start_17a .. :try_end_18b} :catchall_244

    .line 385
    move-object/from16 v37, v5

    move-object/from16 v38, v6

    const/4 v5, 0x0

    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v6    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v37, "attrs":Landroid/util/AttributeSet;
    .local v38, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    :try_start_190
    invoke-virtual {v2, v5, v5}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getResourceId(II)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeNameResId(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0
    :try_end_198
    .catchall {:try_start_190 .. :try_end_198} :catchall_23d

    .line 387
    move/from16 v33, v7

    const/4 v6, 0x1

    .end local v7    # "depth":I
    .local v33, "depth":I
    :try_start_19b
    invoke-virtual {v2, v6, v5}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getResourceId(II)I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeIconResId(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 390
    move-object/from16 v5, v24

    .end local v24    # "pkLanguageTag":Ljava/lang/String;
    .local v5, "pkLanguageTag":Ljava/lang/String;
    if-nez v5, :cond_1a9

    const/4 v7, 0x0

    goto :goto_1ae

    :cond_1a9
    new-instance v7, Landroid/icu/util/ULocale;

    invoke-direct {v7, v5}, Landroid/icu/util/ULocale;-><init>(Ljava/lang/String;)V
    :try_end_1ae
    .catchall {:try_start_19b .. :try_end_1ae} :catchall_238

    .line 391
    :goto_1ae
    if-nez v23, :cond_1bb

    :try_start_1b0
    const-string v24, ""
    :try_end_1b2
    .catchall {:try_start_1b0 .. :try_end_1b2} :catchall_1b5

    move-object/from16 v6, v24

    goto :goto_1bd

    .line 376
    .end local v5    # "pkLanguageTag":Ljava/lang/String;
    .end local v23    # "pkLayoutType":Ljava/lang/String;
    :catchall_1b5
    move-exception v0

    move-object v5, v0

    move-object/from16 v6, v18

    goto/16 :goto_24e

    .line 391
    .restart local v5    # "pkLanguageTag":Ljava/lang/String;
    .restart local v23    # "pkLayoutType":Ljava/lang/String;
    :cond_1bb
    move-object/from16 v6, v23

    .line 389
    :goto_1bd
    :try_start_1bd
    invoke-virtual {v0, v7, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setPhysicalKeyboardHint(Landroid/icu/util/ULocale;Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 392
    const/16 v6, 0x9

    invoke-virtual {v2, v6}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setLanguageTag(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 394
    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeLocale(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 396
    const/4 v6, 0x3

    invoke-virtual {v2, v6}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeMode(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 398
    const/4 v7, 0x4

    invoke-virtual {v2, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeExtraValue(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 400
    move-object/from16 v20, v5

    const/4 v6, 0x5

    const/4 v7, 0x0

    .end local v5    # "pkLanguageTag":Ljava/lang/String;
    .local v20, "pkLanguageTag":Ljava/lang/String;
    invoke-virtual {v2, v6, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setIsAuxiliary(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 402
    const/4 v5, 0x6

    invoke-virtual {v2, v5, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v6

    invoke-virtual {v0, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setOverridesImplicitlyEnabledSubtype(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 405
    const/4 v6, 0x7

    invoke-virtual {v2, v6, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getInt(II)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setSubtypeId(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 407
    const/16 v5, 0x8

    invoke-virtual {v2, v5, v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getBoolean(IZ)Z

    move-result v6

    invoke-virtual {v0, v6}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->setIsAsciiCapable(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;->build()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0
    :try_end_212
    .catchall {:try_start_1bd .. :try_end_212} :catchall_238

    .line 409
    .end local v20    # "pkLanguageTag":Ljava/lang/String;
    .end local v23    # "pkLayoutType":Ljava/lang/String;
    .local v0, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    if-eqz v2, :cond_217

    :try_start_214
    invoke-virtual {v2}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->close()V
    :try_end_217
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_214 .. :try_end_217} :catch_127
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_214 .. :try_end_217} :catch_127
    .catch Ljava/lang/NumberFormatException; {:try_start_214 .. :try_end_217} :catch_127
    .catchall {:try_start_214 .. :try_end_217} :catchall_11c

    .line 410
    .end local v2    # "a":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    :cond_217
    :try_start_217
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->isAuxiliary()Z

    move-result v2
    :try_end_21b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_217 .. :try_end_21b} :catch_277
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_217 .. :try_end_21b} :catch_277
    .catch Ljava/lang/NumberFormatException; {:try_start_217 .. :try_end_21b} :catch_277
    .catchall {:try_start_217 .. :try_end_21b} :catchall_26c

    if-nez v2, :cond_220

    .line 411
    const/4 v2, 0x0

    move/from16 v21, v2

    .line 413
    :cond_220
    move-object/from16 v6, v18

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :try_start_222
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_225
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_222 .. :try_end_225} :catch_423
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_222 .. :try_end_225} :catch_423
    .catch Ljava/lang/NumberFormatException; {:try_start_222 .. :try_end_225} :catch_423
    .catchall {:try_start_222 .. :try_end_225} :catchall_41b

    .line 414
    move v0, v5

    move-object/from16 v18, v6

    move-object/from16 v24, v8

    move/from16 v23, v11

    move/from16 v7, v33

    move-object/from16 v2, v36

    move-object/from16 v5, v37

    move-object/from16 v6, v38

    const/16 v8, 0xa

    .end local v0    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    goto/16 :goto_136

    .line 376
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v2    # "a":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_238
    move-exception v0

    move-object/from16 v6, v18

    move-object v5, v0

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    goto :goto_24e

    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v33    # "depth":I
    .restart local v7    # "depth":I
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_23d
    move-exception v0

    move/from16 v33, v7

    move-object/from16 v6, v18

    move-object v5, v0

    .end local v7    # "depth":I
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v33    # "depth":I
    goto :goto_24e

    .end local v33    # "depth":I
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v7    # "depth":I
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_244
    move-exception v0

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move/from16 v33, v7

    move-object/from16 v6, v18

    move-object v5, v0

    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v7    # "depth":I
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v33    # "depth":I
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    :goto_24e
    if-eqz v2, :cond_259

    :try_start_250
    invoke-virtual {v2}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->close()V
    :try_end_253
    .catchall {:try_start_250 .. :try_end_253} :catchall_254

    goto :goto_259

    :catchall_254
    move-exception v0

    move-object v7, v0

    :try_start_256
    invoke-virtual {v5, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :cond_259
    :goto_259
    throw v5

    .line 371
    .end local v33    # "depth":I
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v2, "res":Landroid/content/res/Resources;
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v5    # "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v7    # "depth":I
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :cond_25a
    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move/from16 v33, v7

    move-object/from16 v6, v18

    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v7    # "depth":I
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v33    # "depth":I
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "Meta-data in input-method does not start with subtype tag"

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    throw v0
    :try_end_26c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_256 .. :try_end_26c} :catch_423
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_256 .. :try_end_26c} :catch_423
    .catch Ljava/lang/NumberFormatException; {:try_start_256 .. :try_end_26c} :catch_423
    .catchall {:try_start_256 .. :try_end_26c} :catchall_41b

    .line 419
    .end local v8    # "nodeName":Ljava/lang/String;
    .end local v11    # "type":I
    .end local v26    # "isVrOnly":Z
    .end local v28    # "isVirtualDeviceOnly":Z
    .end local v33    # "depth":I
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_26c
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    goto/16 :goto_462

    .line 415
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catch_277
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    goto/16 :goto_446

    .line 364
    .restart local v2    # "res":Landroid/content/res/Resources;
    .restart local v5    # "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v7    # "depth":I
    .restart local v11    # "type":I
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v24, "nodeName":Ljava/lang/String;
    .restart local v26    # "isVrOnly":Z
    .restart local v28    # "isVirtualDeviceOnly":Z
    :cond_282
    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move/from16 v33, v7

    move-object/from16 v6, v18

    .line 419
    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v7    # "depth":I
    .end local v11    # "type":I
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v24    # "nodeName":Ljava/lang/String;
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :goto_28c
    if-eqz v16, :cond_291

    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->close()V

    .line 422
    :cond_291
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_29c

    .line 423
    const/16 v21, 0x0

    move/from16 v0, v21

    goto :goto_29e

    .line 422
    :cond_29c
    move/from16 v0, v21

    .line 426
    .end local v21    # "isAuxIme":Z
    .local v0, "isAuxIme":Z
    :goto_29e
    if-eqz v3, :cond_2e4

    .line 427
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v2

    .line 428
    .local v2, "N":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2a5
    if-ge v5, v2, :cond_2e4

    .line 429
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/inputmethod/InputMethodSubtype;

    .line 430
    .local v7, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2b7

    .line 431
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e1

    .line 433
    :cond_2b7
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Duplicated subtype definition found: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 434
    invoke-virtual {v7}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, ", "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Landroid/view/inputmethod/InputMethodSubtype;->getMode()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 433
    const-string v11, "InputMethodInfo"

    invoke-static {v11, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    .end local v7    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_2e1
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a5

    .line 438
    .end local v2    # "N":I
    .end local v5    # "i":I
    :cond_2e4
    new-instance v2, Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-direct {v2, v6}, Landroid/view/inputmethod/InputMethodSubtypeArray;-><init>(Ljava/util/List;)V

    iput-object v2, v1, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    .line 439
    iput-object v12, v1, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    .line 440
    iput-object v13, v1, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    .line 441
    iput-object v14, v1, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    .line 442
    iput v15, v1, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    .line 443
    iput-boolean v0, v1, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    .line 444
    move/from16 v2, v19

    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    iput-boolean v2, v1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    .line 445
    move/from16 v5, v25

    .end local v25    # "inlineSuggestionsEnabled":Z
    .local v5, "inlineSuggestionsEnabled":Z
    iput-boolean v5, v1, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    .line 446
    move/from16 v8, v22

    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .local v8, "supportsInlineSuggestionsWithTouchExploration":Z
    iput-boolean v8, v1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    .line 448
    iput-boolean v9, v1, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    .line 449
    iput-boolean v10, v1, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    .line 450
    move/from16 v7, v26

    .end local v26    # "isVrOnly":Z
    .local v7, "isVrOnly":Z
    iput-boolean v7, v1, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    .line 451
    move/from16 v11, v28

    .end local v28    # "isVirtualDeviceOnly":Z
    .local v11, "isVirtualDeviceOnly":Z
    iput-boolean v11, v1, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    .line 452
    return-void

    .line 419
    .end local v0    # "isAuxIme":Z
    .end local v2    # "supportsSwitchingToNextInputMethod":Z
    .end local v5    # "inlineSuggestionsEnabled":Z
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v7    # "isVrOnly":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "isVirtualDeviceOnly":Z
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catchall_30e
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v8, v22

    move/from16 v5, v25

    move v7, v5

    move/from16 v5, v21

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .restart local v2    # "supportsSwitchingToNextInputMethod":Z
    .restart local v5    # "inlineSuggestionsEnabled":Z
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    goto/16 :goto_462

    .line 415
    .end local v2    # "supportsSwitchingToNextInputMethod":Z
    .end local v5    # "inlineSuggestionsEnabled":Z
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catch_31c
    move-exception v0

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v8, v22

    move/from16 v5, v25

    move v7, v5

    move/from16 v5, v21

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .restart local v2    # "supportsSwitchingToNextInputMethod":Z
    .restart local v5    # "inlineSuggestionsEnabled":Z
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    goto/16 :goto_446

    .line 320
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .local v2, "res":Landroid/content/res/Resources;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v7, "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .local v23, "type":I
    .restart local v24    # "nodeName":Ljava/lang/String;
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catchall_32a
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v8, v22

    move/from16 v5, v25

    move-object v11, v0

    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    .local v5, "inlineSuggestionsEnabled":Z
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    goto/16 :goto_39a

    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v2, "res":Landroid/content/res/Resources;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v11, "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catchall_33c
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v8, v22

    move/from16 v5, v25

    move-object v11, v0

    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    .local v5, "inlineSuggestionsEnabled":Z
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    goto :goto_39a

    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v2, "res":Landroid/content/res/Resources;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catchall_34f
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v2, v19

    move/from16 v5, v25

    move-object v11, v0

    move/from16 v8, v22

    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    .local v5, "inlineSuggestionsEnabled":Z
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    goto :goto_39a

    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v2, "res":Landroid/content/res/Resources;
    .local v5, "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    :catchall_362
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v2, v19

    move-object v11, v0

    move/from16 v8, v22

    move/from16 v5, v25

    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    goto :goto_39a

    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .local v2, "res":Landroid/content/res/Resources;
    .restart local v5    # "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    :catchall_375
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move-object v11, v0

    move/from16 v2, v19

    move/from16 v8, v22

    move/from16 v5, v25

    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "attrs":Landroid/util/AttributeSet;
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    goto :goto_39a

    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v2    # "res":Landroid/content/res/Resources;
    .restart local v5    # "attrs":Landroid/util/AttributeSet;
    .local v6, "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_388
    move-exception v0

    move-object/from16 v36, v2

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move-object v11, v0

    move/from16 v2, v19

    move/from16 v5, v25

    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .local v2, "supportsSwitchingToNextInputMethod":Z
    .local v5, "inlineSuggestionsEnabled":Z
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    :goto_39a
    if-eqz v7, :cond_3a5

    :try_start_39c
    invoke-virtual {v7}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->close()V
    :try_end_39f
    .catchall {:try_start_39c .. :try_end_39f} :catchall_3a0

    goto :goto_3a5

    :catchall_3a0
    move-exception v0

    move-object v1, v0

    :try_start_3a2
    invoke-virtual {v11, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "supportsSwitchingToNextInputMethod":Z
    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v5    # "inlineSuggestionsEnabled":Z
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v21    # "isAuxIme":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :cond_3a5
    :goto_3a5
    throw v11
    :try_end_3a6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3a2 .. :try_end_3a6} :catch_3ae
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3a2 .. :try_end_3a6} :catch_3ae
    .catch Ljava/lang/NumberFormatException; {:try_start_3a2 .. :try_end_3a6} :catch_3ae
    .catchall {:try_start_3a2 .. :try_end_3a6} :catchall_3a6

    .line 419
    .end local v7    # "sa":Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .end local v23    # "type":I
    .end local v24    # "nodeName":Ljava/lang/String;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .end local v38    # "readTracker":Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .restart local v2    # "supportsSwitchingToNextInputMethod":Z
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v5    # "inlineSuggestionsEnabled":Z
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "isAuxIme":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_3a6
    move-exception v0

    move/from16 v19, v2

    move v7, v5

    move/from16 v5, v21

    goto/16 :goto_462

    .line 415
    :catch_3ae
    move-exception v0

    move/from16 v19, v2

    move v7, v5

    move/from16 v5, v21

    goto/16 :goto_446

    .line 419
    .end local v2    # "supportsSwitchingToNextInputMethod":Z
    .end local v5    # "inlineSuggestionsEnabled":Z
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .local v7, "inlineSuggestionsEnabled":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    :catchall_3b6
    move-exception v0

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v5, v21

    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    goto/16 :goto_462

    .line 415
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catch_3c3
    move-exception v0

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v5, v21

    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    goto/16 :goto_446

    .line 315
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .local v2, "res":Landroid/content/res/Resources;
    .local v5, "nodeName":Ljava/lang/String;
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v19, "attrs":Landroid/util/AttributeSet;
    .restart local v23    # "type":I
    :cond_3d0
    move-object/from16 v36, v2

    move-object/from16 v24, v5

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v37, v19

    move/from16 v19, v6

    move-object/from16 v6, v18

    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "nodeName":Ljava/lang/String;
    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v19, "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v24    # "nodeName":Ljava/lang/String;
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    .restart local v37    # "attrs":Landroid/util/AttributeSet;
    :try_start_3e0
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Meta-data does not start with input-method tag"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    throw v0

    .line 419
    .end local v23    # "type":I
    .end local v24    # "nodeName":Ljava/lang/String;
    .end local v36    # "res":Landroid/content/res/Resources;
    .end local v37    # "attrs":Landroid/util/AttributeSet;
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v21    # "isAuxIme":Z
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_3e8
    move-exception v0

    move/from16 v19, v6

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v5, v21

    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    goto/16 :goto_462

    .line 415
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catch_3f7
    move-exception v0

    move/from16 v19, v6

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    move/from16 v5, v21

    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    goto :goto_446

    .line 302
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v2    # "res":Landroid/content/res/Resources;
    .local v5, "isAuxIme":Z
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :cond_405
    move-object/from16 v36, v2

    move/from16 v21, v5

    move/from16 v19, v6

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v5    # "isAuxIme":Z
    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v36    # "res":Landroid/content/res/Resources;
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "No android.view.im meta-data"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    throw v0
    :try_end_41b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3e0 .. :try_end_41b} :catch_423
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3e0 .. :try_end_41b} :catch_423
    .catch Ljava/lang/NumberFormatException; {:try_start_3e0 .. :try_end_41b} :catch_423
    .catchall {:try_start_3e0 .. :try_end_41b} :catchall_41b

    .line 419
    .end local v36    # "res":Landroid/content/res/Resources;
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_41b
    move-exception v0

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    goto :goto_462

    .line 415
    :catch_423
    move-exception v0

    move/from16 v5, v21

    move/from16 v8, v22

    move/from16 v7, v25

    goto :goto_446

    .line 419
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v5    # "isAuxIme":Z
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_42b
    move-exception v0

    move/from16 v21, v5

    move/from16 v19, v6

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    .end local v5    # "isAuxIme":Z
    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v21    # "isAuxIme":Z
    .restart local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v25    # "inlineSuggestionsEnabled":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    goto :goto_462

    .line 415
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v21    # "isAuxIme":Z
    .end local v22    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v25    # "inlineSuggestionsEnabled":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local v5    # "isAuxIme":Z
    .local v6, "supportsSwitchingToNextInputMethod":Z
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catch_439
    move-exception v0

    move/from16 v21, v5

    move/from16 v19, v6

    move/from16 v25, v7

    move/from16 v22, v8

    move-object/from16 v34, v11

    move-object/from16 v6, v18

    .line 416
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v18    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .local v0, "e":Ljava/lang/Exception;
    .local v6, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    :goto_446
    :try_start_446
    new-instance v1, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unable to create context for: "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v11, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v5    # "isAuxIme":Z
    .end local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v7    # "inlineSuggestionsEnabled":Z
    .end local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .end local v9    # "suppressesSpellChecker":Z
    .end local v10    # "showInInputMethodPicker":Z
    .end local v12    # "settingsActivityComponent":Ljava/lang/String;
    .end local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .end local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .end local v15    # "isDefaultResId":I
    .end local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v19    # "supportsSwitchingToNextInputMethod":Z
    .end local v34    # "pm":Landroid/content/pm/PackageManager;
    .end local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "service":Landroid/content/pm/ResolveInfo;
    .end local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    throw v1
    :try_end_461
    .catchall {:try_start_446 .. :try_end_461} :catchall_461

    .line 419
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local v4    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v5    # "isAuxIme":Z
    .restart local v6    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local v7    # "inlineSuggestionsEnabled":Z
    .restart local v8    # "supportsInlineSuggestionsWithTouchExploration":Z
    .restart local v9    # "suppressesSpellChecker":Z
    .restart local v10    # "showInInputMethodPicker":Z
    .restart local v12    # "settingsActivityComponent":Ljava/lang/String;
    .restart local v13    # "languageSettingsActivityComponent":Ljava/lang/String;
    .restart local v14    # "stylusHandwritingSettingsActivity":Ljava/lang/String;
    .restart local v15    # "isDefaultResId":I
    .restart local v16    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v19    # "supportsSwitchingToNextInputMethod":Z
    .restart local v34    # "pm":Landroid/content/pm/PackageManager;
    .restart local p0    # "this":Landroid/view/inputmethod/InputMethodInfo;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "service":Landroid/content/pm/ResolveInfo;
    .restart local p3    # "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :catchall_461
    move-exception v0

    :goto_462
    if-eqz v16, :cond_467

    invoke-interface/range {v16 .. v16}, Landroid/content/res/XmlResourceParser;->close()V

    .line 420
    :cond_467
    throw v0
.end method

.method public constructor blacklist <init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V
    .registers 33
    .param p1, "ri"    # Landroid/content/pm/ResolveInfo;
    .param p2, "isAuxIme"    # Z
    .param p3, "settingsActivity"    # Ljava/lang/String;
    .param p4, "languageSettingsActivity"    # Ljava/lang/String;
    .param p6, "isDefaultResId"    # I
    .param p7, "forceDefault"    # Z
    .param p8, "supportsSwitchingToNextInputMethod"    # Z
    .param p9, "inlineSuggestionsEnabled"    # Z
    .param p10, "isVrOnly"    # Z
    .param p11, "isVirtualDeviceOnly"    # Z
    .param p12, "handledConfigChanges"    # I
    .param p13, "supportsStylusHandwriting"    # Z
    .param p14, "supportsConnectionlessStylusHandwriting"    # Z
    .param p15, "stylusHandwritingSettingsActivityAttr"    # Ljava/lang/String;
    .param p16, "supportsInlineSuggestionsWithTouchExploration"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/ResolveInfo;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;IZZZZZIZZ",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 717
    .local p5, "subtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 718
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 719
    .local v2, "si":Landroid/content/pm/ServiceInfo;
    iput-object v1, v0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    .line 720
    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v5, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    .line 721
    move-object/from16 v3, p3

    iput-object v3, v0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    .line 722
    move-object/from16 v4, p4

    iput-object v4, v0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    .line 723
    move/from16 v5, p6

    iput v5, v0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    .line 724
    move/from16 v6, p2

    iput-boolean v6, v0, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    .line 725
    new-instance v7, Landroid/view/inputmethod/InputMethodSubtypeArray;

    move-object/from16 v8, p5

    invoke-direct {v7, v8}, Landroid/view/inputmethod/InputMethodSubtypeArray;-><init>(Ljava/util/List;)V

    iput-object v7, v0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    .line 726
    move/from16 v7, p7

    iput-boolean v7, v0, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    .line 727
    move/from16 v9, p8

    iput-boolean v9, v0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    .line 728
    move/from16 v10, p9

    iput-boolean v10, v0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    .line 729
    move/from16 v11, p16

    iput-boolean v11, v0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    .line 731
    const/4 v12, 0x0

    iput-boolean v12, v0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    .line 732
    const/4 v12, 0x1

    iput-boolean v12, v0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    .line 733
    move/from16 v12, p10

    iput-boolean v12, v0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    .line 734
    move/from16 v13, p11

    iput-boolean v13, v0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    .line 735
    move/from16 v14, p12

    iput v14, v0, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    .line 736
    move/from16 v15, p13

    iput-boolean v15, v0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    .line 737
    move/from16 v1, p14

    iput-boolean v1, v0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    .line 738
    move-object/from16 v1, p15

    iput-object v1, v0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    .line 739
    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/util/List;IZ)V
    .registers 24
    .param p1, "ri"    # Landroid/content/pm/ResolveInfo;
    .param p2, "isAuxIme"    # Z
    .param p3, "settingsActivity"    # Ljava/lang/String;
    .param p5, "isDefaultResId"    # I
    .param p6, "forceDefault"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/ResolveInfo;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;IZ)V"
        }
    .end annotation

    .local p4, "subtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    .line 679
    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 687
    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/util/List;IZZZ)V
    .registers 26
    .param p1, "ri"    # Landroid/content/pm/ResolveInfo;
    .param p2, "isAuxIme"    # Z
    .param p3, "settingsActivity"    # Ljava/lang/String;
    .param p5, "isDefaultResId"    # I
    .param p6, "forceDefault"    # Z
    .param p7, "supportsSwitchingToNextInputMethod"    # Z
    .param p8, "isVrOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/ResolveInfo;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;IZZZ)V"
        }
    .end annotation

    .local p4, "subtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v10, p8

    .line 696
    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 704
    return-void
.end method

.method constructor greylist-max-o <init>(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "source"    # Landroid/os/Parcel;

    .line 554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 555
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    .line 556
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    .line 557
    invoke-virtual {p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    .line 558
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    .line 559
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_25

    move v0, v2

    goto :goto_26

    :cond_25
    move v0, v1

    :goto_26
    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    .line 560
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_30

    move v0, v2

    goto :goto_31

    :cond_30
    move v0, v1

    :goto_31
    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    .line 561
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_3b

    move v0, v2

    goto :goto_3c

    :cond_3b
    move v0, v1

    :goto_3c
    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    .line 562
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_45

    goto :goto_46

    :cond_45
    move v2, v1

    :goto_46
    iput-boolean v2, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    .line 563
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    .line 564
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    .line 565
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    .line 566
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    .line 567
    sget-object v0, Landroid/content/pm/ResolveInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    .line 568
    new-instance v0, Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-direct {v0, p1}, Landroid/view/inputmethod/InputMethodSubtypeArray;-><init>(Landroid/os/Parcel;)V

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    .line 569
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    .line 570
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    .line 571
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    .line 572
    invoke-virtual {p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    .line 573
    iput-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    .line 574
    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/inputmethod/InputMethodInfo;)V
    .registers 3
    .param p1, "source"    # Landroid/view/inputmethod/InputMethodInfo;

    .line 512
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/view/inputmethod/InputMethodInfo;Ljava/util/List;)V

    .line 513
    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/inputmethod/InputMethodInfo;Ljava/util/List;)V
    .registers 8
    .param p1, "source"    # Landroid/view/inputmethod/InputMethodInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/inputmethod/InputMethodInfo;",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;)V"
        }
    .end annotation

    .line 519
    .local p2, "additionalSubtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 520
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    .line 521
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    .line 522
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    .line 523
    iget v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    iput v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    .line 524
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    .line 525
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    .line 526
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    .line 527
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    .line 529
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    .line 530
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    .line 531
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    .line 532
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    .line 533
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    .line 534
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 535
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    goto :goto_68

    .line 537
    :cond_42
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtypeArray;->toList()Ljava/util/ArrayList;

    move-result-object v0

    .line 538
    .local v0, "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    .line 539
    .local v1, "additionalSubtypeCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4d
    if-ge v2, v1, :cond_61

    .line 540
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodSubtype;

    .line 541
    .local v3, "additionalSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5e

    .line 542
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    .end local v3    # "additionalSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    :cond_5e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    .line 545
    .end local v2    # "i":I
    :cond_61
    new-instance v2, Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-direct {v2, v0}, Landroid/view/inputmethod/InputMethodSubtypeArray;-><init>(Ljava/util/List;)V

    iput-object v2, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    .line 547
    .end local v0    # "subtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v1    # "additionalSubtypeCount":I
    :goto_68
    iget v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    iput v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    .line 548
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    .line 549
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    .line 550
    iget-boolean v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    iput-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    .line 551
    iget-object v0, p1, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    iput-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    .line 552
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;)V
    .registers 22
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "settingsActivity"    # Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v3, p4

    .line 581
    invoke-static/range {p1 .. p3}, Landroid/view/inputmethod/InputMethodInfo;->buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 591
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;I)V
    .registers 23
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "settingsActivity"    # Ljava/lang/String;
    .param p5, "handledConfigChanges"    # I

    move-object/from16 v0, p0

    move-object/from16 v3, p4

    move/from16 v12, p5

    .line 660
    invoke-static/range {p1 .. p3}, Landroid/view/inputmethod/InputMethodInfo;->buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 670
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "settingsActivity"    # Ljava/lang/String;
    .param p5, "languageSettingsActivity"    # Ljava/lang/String;
    .param p6, "supportStylusHandwriting"    # Z
    .param p7, "stylusHandwritingSettingsActivityAttr"    # Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move/from16 v13, p6

    move-object/from16 v15, p7

    .line 621
    invoke-static/range {p1 .. p3}, Landroid/view/inputmethod/InputMethodInfo;->buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 629
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .registers 26
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "settingsActivity"    # Ljava/lang/String;
    .param p5, "languageSettingsActivity"    # Ljava/lang/String;
    .param p6, "supportStylusHandwriting"    # Z
    .param p7, "supportConnectionlessStylusHandwriting"    # Z
    .param p8, "stylusHandwritingSettingsActivityAttr"    # Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move/from16 v13, p6

    move/from16 v14, p7

    move-object/from16 v15, p8

    .line 642
    invoke-static/range {p1 .. p3}, Landroid/view/inputmethod/InputMethodInfo;->buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 650
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 24
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "settingsActivity"    # Ljava/lang/String;
    .param p5, "supportStylusHandwriting"    # Z
    .param p6, "stylusHandwritingSettingsActivityAttr"    # Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v3, p4

    move/from16 v13, p5

    move-object/from16 v15, p6

    .line 602
    invoke-static/range {p1 .. p3}, Landroid/view/inputmethod/InputMethodInfo;->buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v16}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/pm/ResolveInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;IZZZZZIZZLjava/lang/String;Z)V

    .line 610
    return-void
.end method

.method private static blacklist buildFakeResolveInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/pm/ResolveInfo;
    .registers 7
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/CharSequence;

    .line 743
    new-instance v0, Landroid/content/pm/ResolveInfo;

    invoke-direct {v0}, Landroid/content/pm/ResolveInfo;-><init>()V

    .line 744
    .local v0, "ri":Landroid/content/pm/ResolveInfo;
    new-instance v1, Landroid/content/pm/ServiceInfo;

    invoke-direct {v1}, Landroid/content/pm/ServiceInfo;-><init>()V

    .line 745
    .local v1, "si":Landroid/content/pm/ServiceInfo;
    new-instance v2, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v2}, Landroid/content/pm/ApplicationInfo;-><init>()V

    .line 746
    .local v2, "ai":Landroid/content/pm/ApplicationInfo;
    iput-object p0, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 747
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z

    .line 748
    iput-object v2, v1, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 749
    iput-boolean v3, v1, Landroid/content/pm/ServiceInfo;->enabled:Z

    .line 750
    iput-object p0, v1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 751
    iput-object p1, v1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 752
    iput-boolean v3, v1, Landroid/content/pm/ServiceInfo;->exported:Z

    .line 753
    iput-object p2, v1, Landroid/content/pm/ServiceInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 754
    iput-object v1, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 755
    return-object v0
.end method

.method public static greylist-max-o computeId(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 5
    .param p0, "service"    # Landroid/content/pm/ResolveInfo;

    .line 248
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 249
    .local v0, "si":Landroid/content/pm/ServiceInfo;
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist validateXmlMetaData(Landroid/content/pm/ServiceInfo;Landroid/content/res/Resources;)V
    .registers 13
    .param p0, "si"    # Landroid/content/pm/ServiceInfo;
    .param p1, "res"    # Landroid/content/res/Resources;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/content/pm/PackageManager$NameNotFoundException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 466
    iget-object v0, p0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 467
    .local v0, "metaData":Landroid/os/Bundle;
    if-nez v0, :cond_5

    .line 469
    return-void

    .line 471
    :cond_5
    const-string v1, "android.view.im"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 472
    .local v1, "resourceId":I
    if-nez v1, :cond_e

    .line 474
    return-void

    .line 477
    :cond_e
    iget-object v2, p0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    if-eqz v2, :cond_25

    iget-object v2, p0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x3e8

    if-gt v2, v3, :cond_1d

    goto :goto_25

    .line 478
    :cond_1d
    new-instance v2, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v3, "Input method name exceeds 1000 characters"

    invoke-direct {v2, v3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 483
    :cond_25
    :goto_25
    const-wide/16 v2, 0x0

    .line 486
    .local v2, "totalBytesSkipped":J
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    .line 487
    .local v4, "is":Ljava/io/InputStream;
    :goto_2b
    const-wide/32 v5, 0x32000

    cmp-long v7, v2, v5

    if-gez v7, :cond_43

    .line 488
    sub-long v7, v5, v2

    :try_start_34
    invoke-virtual {v4, v7, v8}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v7

    .line 489
    .local v7, "bytesSkipped":J
    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-gtz v9, :cond_3f

    .line 491
    goto :goto_43

    .line 493
    :cond_3f
    add-long/2addr v2, v7

    .line 494
    .end local v7    # "bytesSkipped":J
    goto :goto_2b

    .line 486
    :catchall_41
    move-exception v5

    goto :goto_70

    .line 497
    :cond_43
    :goto_43
    cmp-long v5, v2, v5

    if-nez v5, :cond_7b

    .line 499
    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_4f

    goto :goto_7b

    .line 500
    :cond_4f
    new-instance v5, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Input method metadata exceeds maximum allowed limit of 200KB for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ". InputMethod will not be loaded. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .end local v0    # "metaData":Landroid/os/Bundle;
    .end local v1    # "resourceId":I
    .end local v2    # "totalBytesSkipped":J
    .end local v4    # "is":Ljava/io/InputStream;
    .end local p0    # "si":Landroid/content/pm/ServiceInfo;
    .end local p1    # "res":Landroid/content/res/Resources;
    throw v5
    :try_end_70
    .catchall {:try_start_34 .. :try_end_70} :catchall_41

    .line 486
    .restart local v0    # "metaData":Landroid/os/Bundle;
    .restart local v1    # "resourceId":I
    .restart local v2    # "totalBytesSkipped":J
    .restart local v4    # "is":Ljava/io/InputStream;
    .restart local p0    # "si":Landroid/content/pm/ServiceInfo;
    .restart local p1    # "res":Landroid/content/res/Resources;
    :goto_70
    if-eqz v4, :cond_7a

    :try_start_72
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_7a

    :catchall_76
    move-exception v6

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7a
    :goto_7a
    throw v5

    .line 505
    :cond_7b
    :goto_7b
    if-eqz v4, :cond_80

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 506
    .end local v4    # "is":Ljava/io/InputStream;
    :cond_80
    return-void
.end method


# virtual methods
.method public blacklist createImeLanguageSettingsActivityIntent()Landroid/content/Intent;
    .registers 5

    .line 971
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 972
    const/4 v0, 0x0

    return-object v0

    .line 974
    :cond_a
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.view.inputmethod.action.IME_LANGUAGE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;

    .line 975
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodInfo;->getServiceInfo()Landroid/content/pm/ServiceInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public whitelist createStylusHandwritingSettingsActivityIntent()Landroid/content/Intent;
    .registers 5

    .line 946
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    if-nez v0, :cond_d

    goto :goto_26

    .line 951
    :cond_d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.view.inputmethod.action.STYLUS_HANDWRITING_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;

    .line 952
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodInfo;->getServiceInfo()Landroid/content/pm/ServiceInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    return-object v0

    .line 948
    :cond_26
    :goto_26
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 1138
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist dump(Landroid/util/Printer;Ljava/lang/String;)V
    .registers 6
    .param p1, "pw"    # Landroid/util/Printer;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSettingsActivityName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mLanguageSettingsActivityName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsVrOnly="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsVirtualDeviceOnly="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSupportsSwitchingToNextInputMethod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mInlineSuggestionsEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSupportsInlineSuggestionsWithTouchExploration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSuppressesSpellChecker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mShowInInputMethodPicker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSupportsStylusHandwriting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSupportsConnectionlessStylusHandwriting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mStylusHandwritingSettingsActivityAttr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 997
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mIsDefaultResId=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    .line 998
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 997
    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 999
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Service:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 1000
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/ResolveInfo;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 1001
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "InputMethodSubtype array: count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodSubtypeArray;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 1002
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodSubtypeArray;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 1003
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 1022
    if-ne p1, p0, :cond_4

    const/4 v0, 0x1

    return v0

    .line 1023
    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 1025
    :cond_8
    instance-of v1, p1, Landroid/view/inputmethod/InputMethodInfo;

    if-nez v1, :cond_d

    return v0

    .line 1027
    :cond_d
    move-object v0, p1

    check-cast v0, Landroid/view/inputmethod/InputMethodInfo;

    .line 1028
    .local v0, "obj":Landroid/view/inputmethod/InputMethodInfo;
    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    iget-object v2, v0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public whitelist getComponent()Landroid/content/ComponentName;
    .registers 4

    .line 795
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v1, v1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v2, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public whitelist getConfigChanges()I
    .registers 2

    .line 905
    iget v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    return v0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 2

    .line 764
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getIsDefaultResourceId()I
    .registers 2

    .line 874
    iget v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    return v0
.end method

.method public whitelist getPackageName()Ljava/lang/String;
    .registers 2

    .line 771
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getServiceInfo()Landroid/content/pm/ServiceInfo;
    .registers 2

    .line 787
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    return-object v0
.end method

.method public whitelist getServiceName()Ljava/lang/String;
    .registers 2

    .line 779
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSettingsActivity()Ljava/lang/String;
    .registers 2

    .line 831
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSubtypeAt(I)Landroid/view/inputmethod/InputMethodSubtype;
    .registers 3
    .param p1, "index"    # I

    .line 865
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-virtual {v0, p1}, Landroid/view/inputmethod/InputMethodSubtypeArray;->get(I)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getSubtypeCount()I
    .registers 2

    .line 856
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtypeArray;->getCount()I

    move-result v0

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 1033
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public greylist-max-o isAuxiliaryIme()Z
    .registers 2

    .line 1048
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    return v0
.end method

.method public greylist isDefault(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 883
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mForceDefault:Z

    if-eqz v0, :cond_6

    .line 884
    const/4 v0, 0x1

    return v0

    .line 887
    :cond_6
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodInfo;->getIsDefaultResourceId()I

    move-result v1

    if-nez v1, :cond_e

    .line 888
    return v0

    .line 890
    :cond_e
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 891
    .local v1, "res":Landroid/content/res/Resources;
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodInfo;->getIsDefaultResourceId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_22} :catch_23
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_7 .. :try_end_22} :catch_23

    return v0

    .line 892
    .end local v1    # "res":Landroid/content/res/Resources;
    :catch_23
    move-exception v1

    .line 893
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public blacklist isInlineSuggestionsEnabled()Z
    .registers 2

    .line 1064
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    return v0
.end method

.method public blacklist isSystem()Z
    .registers 3

    .line 1041
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    return v1
.end method

.method public whitelist isVirtualDeviceOnly()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 849
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    return v0
.end method

.method public greylist-max-o isVrOnly()Z
    .registers 2

    .line 839
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    return v0
.end method

.method public whitelist loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    .registers 3
    .param p1, "pm"    # Landroid/content/pm/PackageManager;

    .line 816
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0, p1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public whitelist loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    .registers 3
    .param p1, "pm"    # Landroid/content/pm/PackageManager;

    .line 806
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0, p1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public whitelist shouldShowInInputMethodPicker()Z
    .registers 2

    .line 1089
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    return v0
.end method

.method public whitelist supportsConnectionlessStylusHandwriting()Z
    .registers 2

    .line 924
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    return v0
.end method

.method public blacklist supportsInlineSuggestionsWithTouchExploration()Z
    .registers 2

    .line 1073
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    return v0
.end method

.method public whitelist supportsStylusHandwriting()Z
    .registers 2

    .line 914
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    return v0
.end method

.method public greylist-max-o supportsSwitchingToNextInputMethod()Z
    .registers 2

    .line 1056
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    return v0
.end method

.method public whitelist suppressesSpellChecker()Z
    .registers 2

    .line 1080
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 1007
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InputMethodInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settings: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", languageSettings: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1100
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1101
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSettingsActivityName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1102
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mLanguageSettingsActivityName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString8(Ljava/lang/String;)V

    .line 1103
    iget v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsDefaultResId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1104
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsAuxIme:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1105
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsSwitchingToNextInputMethod:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1106
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mInlineSuggestionsEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1107
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsInlineSuggestionsWithTouchExploration:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1108
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSuppressesSpellChecker:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1109
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mShowInInputMethodPicker:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1110
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVrOnly:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1111
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mIsVirtualDeviceOnly:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1112
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mService:Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0, p1, p2}, Landroid/content/pm/ResolveInfo;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1113
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSubtypes:Landroid/view/inputmethod/InputMethodSubtypeArray;

    invoke-virtual {v0, p1}, Landroid/view/inputmethod/InputMethodSubtypeArray;->writeToParcel(Landroid/os/Parcel;)V

    .line 1114
    iget v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mHandledConfigChanges:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1115
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsStylusHandwriting:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1116
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mSupportsConnectionlessStylusHandwriting:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1117
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo;->mStylusHandwritingSettingsActivityAttr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString8(Ljava/lang/String;)V

    .line 1118
    return-void
.end method
