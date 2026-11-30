.class public Landroid/transition/ChangeText;
.super Landroid/transition/Transition;
.source "ChangeText.java"


# static fields
.field public static final greylist-max-o CHANGE_BEHAVIOR_IN:I = 0x2

.field public static final greylist-max-o CHANGE_BEHAVIOR_KEEP:I = 0x0

.field public static final greylist-max-o CHANGE_BEHAVIOR_OUT:I = 0x1

.field public static final greylist-max-o CHANGE_BEHAVIOR_OUT_IN:I = 0x3

.field private static final greylist-max-o LOG_TAG:Ljava/lang/String; = "TextChange"

.field private static final greylist-max-o PROPNAME_TEXT:Ljava/lang/String; = "android:textchange:text"

.field private static final greylist-max-o PROPNAME_TEXT_COLOR:Ljava/lang/String; = "android:textchange:textColor"

.field private static final greylist-max-o PROPNAME_TEXT_SELECTION_END:Ljava/lang/String; = "android:textchange:textSelectionEnd"

.field private static final greylist-max-o PROPNAME_TEXT_SELECTION_START:Ljava/lang/String; = "android:textchange:textSelectionStart"

.field private static final greylist-max-o sTransitionProperties:[Ljava/lang/String;


# instance fields
.field private greylist-max-o mChangeBehavior:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmChangeBehavior(Landroid/transition/ChangeText;)I
    .registers 1

    iget p0, p0, Landroid/transition/ChangeText;->mChangeBehavior:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetSelection(Landroid/transition/ChangeText;Landroid/widget/EditText;II)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/transition/ChangeText;->setSelection(Landroid/widget/EditText;II)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 93
    const-string v0, "android:textchange:textSelectionStart"

    const-string v1, "android:textchange:textSelectionEnd"

    const-string v2, "android:textchange:text"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/transition/ChangeText;->sTransitionProperties:[Ljava/lang/String;

    return-void
.end method

.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Landroid/transition/Transition;-><init>()V

    .line 53
    const/4 v0, 0x0

    iput v0, p0, Landroid/transition/ChangeText;->mChangeBehavior:I

    return-void
.end method

.method private greylist-max-o captureValues(Landroid/transition/TransitionValues;)V
    .registers 6
    .param p1, "transitionValues"    # Landroid/transition/TransitionValues;

    .line 131
    iget-object v0, p1, Landroid/transition/TransitionValues;->view:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_4a

    .line 132
    iget-object v0, p1, Landroid/transition/TransitionValues;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    .line 133
    .local v0, "textview":Landroid/widget/TextView;
    iget-object v1, p1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    const-string v2, "android:textchange:text"

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_37

    .line 135
    iget-object v1, p1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    .line 136
    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 135
    const-string v3, "android:textchange:textSelectionStart"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    iget-object v1, p1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    .line 138
    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 137
    const-string v3, "android:textchange:textSelectionEnd"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :cond_37
    iget v1, p0, Landroid/transition/ChangeText;->mChangeBehavior:I

    if-lez v1, :cond_4a

    .line 141
    iget-object v1, p1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "android:textchange:textColor"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    .end local v0    # "textview":Landroid/widget/TextView;
    :cond_4a
    return-void
.end method

.method private greylist-max-o setSelection(Landroid/widget/EditText;II)V
    .registers 4
    .param p1, "editText"    # Landroid/widget/EditText;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .line 314
    if-ltz p2, :cond_7

    if-ltz p3, :cond_7

    .line 315
    invoke-virtual {p1, p2, p3}, Landroid/widget/EditText;->setSelection(II)V

    .line 317
    :cond_7
    return-void
.end method


# virtual methods
.method public whitelist captureEndValues(Landroid/transition/TransitionValues;)V
    .registers 2
    .param p1, "transitionValues"    # Landroid/transition/TransitionValues;

    .line 153
    invoke-direct {p0, p1}, Landroid/transition/ChangeText;->captureValues(Landroid/transition/TransitionValues;)V

    .line 154
    return-void
.end method

.method public whitelist captureStartValues(Landroid/transition/TransitionValues;)V
    .registers 2
    .param p1, "transitionValues"    # Landroid/transition/TransitionValues;

    .line 148
    invoke-direct {p0, p1}, Landroid/transition/ChangeText;->captureValues(Landroid/transition/TransitionValues;)V

    .line 149
    return-void
.end method

.method public whitelist createAnimator(Landroid/view/ViewGroup;Landroid/transition/TransitionValues;Landroid/transition/TransitionValues;)Landroid/animation/Animator;
    .registers 30
    .param p1, "sceneRoot"    # Landroid/view/ViewGroup;
    .param p2, "startValues"    # Landroid/transition/TransitionValues;
    .param p3, "endValues"    # Landroid/transition/TransitionValues;

    .line 161
    move-object/from16 v10, p0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const/4 v0, 0x0

    if-eqz v11, :cond_1c3

    if-eqz v12, :cond_1c3

    iget-object v1, v11, Landroid/transition/TransitionValues;->view:Landroid/view/View;

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_1c3

    iget-object v1, v12, Landroid/transition/TransitionValues;->view:Landroid/view/View;

    instance-of v1, v1, Landroid/widget/TextView;

    if-nez v1, :cond_19

    goto/16 :goto_1c3

    .line 165
    :cond_19
    iget-object v1, v12, Landroid/transition/TransitionValues;->view:Landroid/view/View;

    move-object v13, v1

    check-cast v13, Landroid/widget/TextView;

    .line 166
    .local v13, "view":Landroid/widget/TextView;
    iget-object v14, v11, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    .line 167
    .local v14, "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v15, v12, Landroid/transition/TransitionValues;->values:Ljava/util/Map;

    .line 168
    .local v15, "endVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "android:textchange:text"

    invoke-interface {v14, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, ""

    if-eqz v2, :cond_33

    .line 169
    invoke-interface {v14, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    goto :goto_34

    :cond_33
    move-object v2, v3

    :goto_34
    move-object v9, v2

    .line 170
    .local v9, "startText":Ljava/lang/CharSequence;
    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_43

    .line 171
    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_44

    :cond_43
    nop

    :goto_44
    move-object v8, v3

    .line 173
    .local v8, "endText":Ljava/lang/CharSequence;
    instance-of v1, v13, Landroid/widget/EditText;

    const/4 v2, -0x1

    if-eqz v1, :cond_9e

    .line 174
    const-string v1, "android:textchange:textSelectionStart"

    invoke-interface {v14, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_5d

    .line 175
    invoke-interface {v14, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_5e

    :cond_5d
    move v3, v2

    .line 176
    .local v3, "startSelectionStart":I
    :goto_5e
    const-string v4, "android:textchange:textSelectionEnd"

    invoke-interface {v14, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_71

    .line 177
    invoke-interface {v14, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_72

    :cond_71
    move v5, v3

    .line 178
    .local v5, "startSelectionEnd":I
    :goto_72
    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_83

    .line 179
    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_84

    :cond_83
    nop

    :goto_84
    move v1, v2

    .line 180
    .local v1, "endSelectionStart":I
    invoke-interface {v15, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_96

    .line 181
    invoke-interface {v15, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_97

    :cond_96
    move v2, v1

    :goto_97
    move/from16 v16, v1

    move/from16 v17, v2

    move v7, v3

    move v6, v5

    .local v2, "endSelectionEnd":I
    goto :goto_a7

    .line 183
    .end local v1    # "endSelectionStart":I
    .end local v2    # "endSelectionEnd":I
    .end local v3    # "startSelectionStart":I
    .end local v5    # "startSelectionEnd":I
    :cond_9e
    move v1, v2

    .local v1, "endSelectionEnd":I
    move v3, v2

    .local v3, "endSelectionStart":I
    move v5, v2

    .restart local v5    # "startSelectionEnd":I
    move/from16 v17, v1

    move v7, v2

    move/from16 v16, v3

    move v6, v5

    .line 185
    .end local v1    # "endSelectionEnd":I
    .end local v3    # "endSelectionStart":I
    .end local v5    # "startSelectionEnd":I
    .local v6, "startSelectionEnd":I
    .local v7, "startSelectionStart":I
    .local v16, "endSelectionStart":I
    .local v17, "endSelectionEnd":I
    :goto_a7
    invoke-interface {v9, v8}, Ljava/lang/CharSequence;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c2

    .line 188
    iget v0, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    const/4 v5, 0x2

    if-eq v0, v5, :cond_bf

    .line 189
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    instance-of v0, v13, Landroid/widget/EditText;

    if-eqz v0, :cond_bf

    .line 191
    move-object v0, v13

    check-cast v0, Landroid/widget/EditText;

    invoke-direct {v10, v0, v7, v6}, Landroid/transition/ChangeText;->setSelection(Landroid/widget/EditText;II)V

    .line 195
    :cond_bf
    iget v0, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    const/4 v4, 0x0

    if-nez v0, :cond_ed

    .line 196
    move/from16 v18, v4

    .local v18, "endColor":I
    move/from16 v19, v4

    .line 197
    .local v19, "startColor":I
    new-array v0, v5, [F

    fill-array-data v0, :array_1c4

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v5

    .line 198
    .local v5, "anim":Landroid/animation/Animator;
    new-instance v4, Landroid/transition/ChangeText$1;

    move-object v0, v4

    move-object/from16 v1, p0

    move-object v2, v9

    move-object v3, v13

    move/from16 v20, v7

    move-object v7, v4

    .end local v7    # "startSelectionStart":I
    .local v20, "startSelectionStart":I
    move-object v4, v8

    move-object v11, v5

    .end local v5    # "anim":Landroid/animation/Animator;
    .local v11, "anim":Landroid/animation/Animator;
    move/from16 v5, v16

    move/from16 v21, v6

    .end local v6    # "startSelectionEnd":I
    .local v21, "startSelectionEnd":I
    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Landroid/transition/ChangeText$1;-><init>(Landroid/transition/ChangeText;Ljava/lang/CharSequence;Landroid/widget/TextView;Ljava/lang/CharSequence;II)V

    invoke-virtual {v11, v7}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move-object/from16 v22, v14

    goto/16 :goto_1a6

    .line 211
    .end local v11    # "anim":Landroid/animation/Animator;
    .end local v18    # "endColor":I
    .end local v19    # "startColor":I
    .end local v20    # "startSelectionStart":I
    .end local v21    # "startSelectionEnd":I
    .restart local v6    # "startSelectionEnd":I
    .restart local v7    # "startSelectionStart":I
    :cond_ed
    move/from16 v21, v6

    move/from16 v20, v7

    .end local v6    # "startSelectionEnd":I
    .end local v7    # "startSelectionStart":I
    .restart local v20    # "startSelectionStart":I
    .restart local v21    # "startSelectionEnd":I
    const-string v0, "android:textchange:textColor"

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 212
    .local v11, "startColor":I
    invoke-interface {v15, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 214
    .local v7, "endColor":I
    const/4 v0, 0x0

    .local v0, "outAnim":Landroid/animation/ValueAnimator;
    const/16 v18, 0x0

    .line 215
    .local v18, "inAnim":Landroid/animation/ValueAnimator;
    iget v1, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    const/4 v6, 0x1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_11f

    iget v1, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    if-ne v1, v6, :cond_115

    goto :goto_11f

    :cond_115
    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v19, v11

    move-object/from16 v22, v14

    move v14, v3

    goto :goto_151

    .line 217
    :cond_11f
    :goto_11f
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    filled-new-array {v1, v4}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 218
    .end local v0    # "outAnim":Landroid/animation/ValueAnimator;
    .local v2, "outAnim":Landroid/animation/ValueAnimator;
    new-instance v0, Landroid/transition/ChangeText$2;

    invoke-direct {v0, v10, v13, v11}, Landroid/transition/ChangeText$2;-><init>(Landroid/transition/ChangeText;Landroid/widget/TextView;I)V

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 225
    new-instance v1, Landroid/transition/ChangeText$3;

    move-object v0, v1

    move/from16 v19, v11

    move-object v11, v1

    .end local v11    # "startColor":I
    .restart local v19    # "startColor":I
    move-object/from16 v1, p0

    move-object v12, v2

    .end local v2    # "outAnim":Landroid/animation/ValueAnimator;
    .local v12, "outAnim":Landroid/animation/ValueAnimator;
    move-object v2, v9

    move-object/from16 v22, v14

    move v14, v3

    .end local v14    # "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .local v22, "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object v3, v13

    move-object v4, v8

    move/from16 v5, v16

    move/from16 v24, v6

    move/from16 v6, v17

    move/from16 v25, v7

    .end local v7    # "endColor":I
    .local v25, "endColor":I
    invoke-direct/range {v0 .. v7}, Landroid/transition/ChangeText$3;-><init>(Landroid/transition/ChangeText;Ljava/lang/CharSequence;Landroid/widget/TextView;Ljava/lang/CharSequence;III)V

    invoke-virtual {v12, v11}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move-object v0, v12

    .line 241
    .end local v12    # "outAnim":Landroid/animation/ValueAnimator;
    .restart local v0    # "outAnim":Landroid/animation/ValueAnimator;
    :goto_151
    iget v1, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    if-eq v1, v14, :cond_15f

    iget v1, v10, Landroid/transition/ChangeText;->mChangeBehavior:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15b

    goto :goto_160

    :cond_15b
    move/from16 v5, v25

    const/4 v3, 0x0

    goto :goto_181

    :cond_15f
    const/4 v2, 0x2

    .line 243
    :goto_160
    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    const/4 v3, 0x0

    filled-new-array {v3, v1}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 244
    .end local v18    # "inAnim":Landroid/animation/ValueAnimator;
    .local v1, "inAnim":Landroid/animation/ValueAnimator;
    new-instance v4, Landroid/transition/ChangeText$4;

    move/from16 v5, v25

    .end local v25    # "endColor":I
    .local v5, "endColor":I
    invoke-direct {v4, v10, v13, v5}, Landroid/transition/ChangeText$4;-><init>(Landroid/transition/ChangeText;Landroid/widget/TextView;I)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 251
    new-instance v4, Landroid/transition/ChangeText$5;

    invoke-direct {v4, v10, v13, v5}, Landroid/transition/ChangeText$5;-><init>(Landroid/transition/ChangeText;Landroid/widget/TextView;I)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move-object/from16 v18, v1

    .line 259
    .end local v1    # "inAnim":Landroid/animation/ValueAnimator;
    .restart local v18    # "inAnim":Landroid/animation/ValueAnimator;
    :goto_181
    if-eqz v0, :cond_19a

    if-eqz v18, :cond_19a

    .line 260
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 261
    .local v1, "anim":Landroid/animation/Animator;
    move-object v4, v1

    check-cast v4, Landroid/animation/AnimatorSet;

    new-array v2, v2, [Landroid/animation/Animator;

    aput-object v0, v2, v3

    aput-object v18, v2, v24

    invoke-virtual {v4, v2}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    move-object v11, v1

    move/from16 v18, v5

    goto :goto_1a6

    .line 262
    .end local v1    # "anim":Landroid/animation/Animator;
    :cond_19a
    if-eqz v0, :cond_1a1

    .line 263
    move-object v1, v0

    move-object v11, v1

    move/from16 v18, v5

    .restart local v1    # "anim":Landroid/animation/Animator;
    goto :goto_1a6

    .line 266
    .end local v1    # "anim":Landroid/animation/Animator;
    :cond_1a1
    move-object/from16 v1, v18

    move-object v11, v1

    move/from16 v18, v5

    .line 269
    .end local v0    # "outAnim":Landroid/animation/ValueAnimator;
    .end local v5    # "endColor":I
    .local v11, "anim":Landroid/animation/Animator;
    .local v18, "endColor":I
    :goto_1a6
    new-instance v12, Landroid/transition/ChangeText$6;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v13

    move-object v3, v8

    move/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    move-object v7, v9

    move-object v14, v8

    .end local v8    # "endText":Ljava/lang/CharSequence;
    .local v14, "endText":Ljava/lang/CharSequence;
    move/from16 v8, v20

    move-object/from16 v23, v9

    .end local v9    # "startText":Ljava/lang/CharSequence;
    .local v23, "startText":Ljava/lang/CharSequence;
    move/from16 v9, v21

    invoke-direct/range {v0 .. v9}, Landroid/transition/ChangeText$6;-><init>(Landroid/transition/ChangeText;Landroid/widget/TextView;Ljava/lang/CharSequence;IIILjava/lang/CharSequence;II)V

    .line 304
    .local v0, "transitionListener":Landroid/transition/Transition$TransitionListener;
    invoke-virtual {v10, v0}, Landroid/transition/ChangeText;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 308
    return-object v11

    .line 310
    .end local v0    # "transitionListener":Landroid/transition/Transition$TransitionListener;
    .end local v11    # "anim":Landroid/animation/Animator;
    .end local v18    # "endColor":I
    .end local v19    # "startColor":I
    .end local v20    # "startSelectionStart":I
    .end local v21    # "startSelectionEnd":I
    .end local v22    # "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v23    # "startText":Ljava/lang/CharSequence;
    .restart local v6    # "startSelectionEnd":I
    .local v7, "startSelectionStart":I
    .restart local v8    # "endText":Ljava/lang/CharSequence;
    .restart local v9    # "startText":Ljava/lang/CharSequence;
    .local v14, "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1c2
    return-object v0

    .line 163
    .end local v6    # "startSelectionEnd":I
    .end local v7    # "startSelectionStart":I
    .end local v8    # "endText":Ljava/lang/CharSequence;
    .end local v9    # "startText":Ljava/lang/CharSequence;
    .end local v13    # "view":Landroid/widget/TextView;
    .end local v14    # "startVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v15    # "endVals":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v16    # "endSelectionStart":I
    .end local v17    # "endSelectionEnd":I
    :cond_1c3
    :goto_1c3
    return-object v0

    :array_1c4
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public greylist-max-o getChangeBehavior()I
    .registers 2

    .line 127
    iget v0, p0, Landroid/transition/ChangeText;->mChangeBehavior:I

    return v0
.end method

.method public whitelist getTransitionProperties()[Ljava/lang/String;
    .registers 2

    .line 117
    sget-object v0, Landroid/transition/ChangeText;->sTransitionProperties:[Ljava/lang/String;

    return-object v0
.end method

.method public greylist-max-o setChangeBehavior(I)Landroid/transition/ChangeText;
    .registers 3
    .param p1, "changeBehavior"    # I

    .line 109
    if-ltz p1, :cond_7

    const/4 v0, 0x3

    if-gt p1, v0, :cond_7

    .line 110
    iput p1, p0, Landroid/transition/ChangeText;->mChangeBehavior:I

    .line 112
    :cond_7
    return-object p0
.end method
