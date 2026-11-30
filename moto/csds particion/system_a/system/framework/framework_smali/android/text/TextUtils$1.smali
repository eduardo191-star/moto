.class Landroid/text/TextUtils$1;
.super Ljava/lang/Object;
.source "TextUtils.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/text/TextUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 879
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Ljava/lang/CharSequence;
    .registers 8
    .param p1, "p"    # Landroid/os/Parcel;

    .line 885
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 887
    .local v0, "kind":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v1

    .line 888
    .local v1, "string":Ljava/lang/String;
    if-nez v1, :cond_c

    .line 889
    const/4 v2, 0x0

    return-object v2

    .line 892
    :cond_c
    const/4 v2, 0x1

    if-ne v0, v2, :cond_10

    .line 893
    return-object v1

    .line 896
    :cond_10
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 899
    .local v2, "sp":Landroid/text/SpannableString;
    :goto_15
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 901
    if-nez v0, :cond_1d

    .line 902
    nop

    .line 1032
    return-object v2

    .line 905
    :cond_1d
    packed-switch v0, :pswitch_data_102

    .line 1027
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bogus span encoding "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1023
    :pswitch_39
    sget-object v3, Landroid/text/style/LineBreakConfigSpan;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    .line 1024
    .local v3, "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 1019
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_41
    new-instance v3, Landroid/text/style/AccessibilityReplacementSpan;

    invoke-direct {v3, p1}, Landroid/text/style/AccessibilityReplacementSpan;-><init>(Landroid/os/Parcel;)V

    .line 1020
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 1015
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_48
    new-instance v3, Landroid/text/style/LineHeightSpan$Standard;

    invoke-direct {v3, p1}, Landroid/text/style/LineHeightSpan$Standard;-><init>(Landroid/os/Parcel;)V

    .line 1016
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 1011
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_4f
    new-instance v3, Landroid/text/style/LineBackgroundSpan$Standard;

    invoke-direct {v3, p1}, Landroid/text/style/LineBackgroundSpan$Standard;-><init>(Landroid/os/Parcel;)V

    .line 1012
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 1007
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_56
    new-instance v3, Landroid/text/style/AccessibilityURLSpan;

    invoke-direct {v3, p1}, Landroid/text/style/AccessibilityURLSpan;-><init>(Landroid/os/Parcel;)V

    .line 1008
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 1003
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_5d
    new-instance v3, Landroid/text/style/AccessibilityClickableSpan;

    invoke-direct {v3, p1}, Landroid/text/style/AccessibilityClickableSpan;-><init>(Landroid/os/Parcel;)V

    .line 1004
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 999
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_64
    new-instance v3, Landroid/text/style/TtsSpan;

    invoke-direct {v3, p1}, Landroid/text/style/TtsSpan;-><init>(Landroid/os/Parcel;)V

    .line 1000
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 995
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_6b
    new-instance v3, Landroid/text/style/LocaleSpan;

    invoke-direct {v3, p1}, Landroid/text/style/LocaleSpan;-><init>(Landroid/os/Parcel;)V

    .line 996
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 991
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_72
    new-instance v3, Landroid/text/style/EasyEditSpan;

    invoke-direct {v3, p1}, Landroid/text/style/EasyEditSpan;-><init>(Landroid/os/Parcel;)V

    .line 992
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 987
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_79
    new-instance v3, Landroid/text/style/SuggestionRangeSpan;

    invoke-direct {v3, p1}, Landroid/text/style/SuggestionRangeSpan;-><init>(Landroid/os/Parcel;)V

    .line 988
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 983
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_80
    new-instance v3, Landroid/text/style/SpellCheckSpan;

    invoke-direct {v3, p1}, Landroid/text/style/SpellCheckSpan;-><init>(Landroid/os/Parcel;)V

    .line 984
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 979
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_87
    new-instance v3, Landroid/text/style/SuggestionSpan;

    invoke-direct {v3, p1}, Landroid/text/style/SuggestionSpan;-><init>(Landroid/os/Parcel;)V

    .line 980
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 975
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_8e
    new-instance v3, Landroid/text/Annotation;

    invoke-direct {v3, p1}, Landroid/text/Annotation;-><init>(Landroid/os/Parcel;)V

    .line 976
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 971
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_95
    new-instance v3, Landroid/text/style/TextAppearanceSpan;

    invoke-direct {v3, p1}, Landroid/text/style/TextAppearanceSpan;-><init>(Landroid/os/Parcel;)V

    .line 972
    .restart local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_fc

    .line 967
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_9c
    new-instance v3, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v3, p1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(Landroid/os/Parcel;)V

    .line 968
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 963
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_a2
    new-instance v3, Landroid/text/style/SubscriptSpan;

    invoke-direct {v3, p1}, Landroid/text/style/SubscriptSpan;-><init>(Landroid/os/Parcel;)V

    .line 964
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 959
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_a8
    new-instance v3, Landroid/text/style/SuperscriptSpan;

    invoke-direct {v3, p1}, Landroid/text/style/SuperscriptSpan;-><init>(Landroid/os/Parcel;)V

    .line 960
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 955
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_ae
    new-instance v3, Landroid/text/style/TypefaceSpan;

    invoke-direct {v3, p1}, Landroid/text/style/TypefaceSpan;-><init>(Landroid/os/Parcel;)V

    .line 956
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 951
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_b4
    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    invoke-direct {v3, p1}, Landroid/text/style/BackgroundColorSpan;-><init>(Landroid/os/Parcel;)V

    .line 952
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 947
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_ba
    new-instance v3, Landroid/text/style/URLSpan;

    invoke-direct {v3, p1}, Landroid/text/style/URLSpan;-><init>(Landroid/os/Parcel;)V

    .line 948
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 943
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_c0
    new-instance v3, Landroid/text/style/LeadingMarginSpan$Standard;

    invoke-direct {v3, p1}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(Landroid/os/Parcel;)V

    .line 944
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 939
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_c6
    new-instance v3, Landroid/text/style/QuoteSpan;

    invoke-direct {v3, p1}, Landroid/text/style/QuoteSpan;-><init>(Landroid/os/Parcel;)V

    .line 940
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 935
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_cc
    new-instance v3, Landroid/text/style/BulletSpan;

    invoke-direct {v3, p1}, Landroid/text/style/BulletSpan;-><init>(Landroid/os/Parcel;)V

    .line 936
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 931
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_d2
    new-instance v3, Landroid/text/style/StyleSpan;

    invoke-direct {v3, p1}, Landroid/text/style/StyleSpan;-><init>(Landroid/os/Parcel;)V

    .line 932
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 927
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_d8
    new-instance v3, Landroid/text/style/UnderlineSpan;

    invoke-direct {v3, p1}, Landroid/text/style/UnderlineSpan;-><init>(Landroid/os/Parcel;)V

    .line 928
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 923
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_de
    new-instance v3, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v3, p1}, Landroid/text/style/StrikethroughSpan;-><init>(Landroid/os/Parcel;)V

    .line 924
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 919
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_e4
    new-instance v3, Landroid/text/style/ScaleXSpan;

    invoke-direct {v3, p1}, Landroid/text/style/ScaleXSpan;-><init>(Landroid/os/Parcel;)V

    .line 920
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 915
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_ea
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    invoke-direct {v3, p1}, Landroid/text/style/RelativeSizeSpan;-><init>(Landroid/os/Parcel;)V

    .line 916
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 911
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_f0
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(Landroid/os/Parcel;)V

    .line 912
    .restart local v3    # "span":Ljava/lang/Object;
    goto :goto_fc

    .line 907
    .end local v3    # "span":Ljava/lang/Object;
    :pswitch_f6
    new-instance v3, Landroid/text/style/AlignmentSpan$Standard;

    invoke-direct {v3, p1}, Landroid/text/style/AlignmentSpan$Standard;-><init>(Landroid/os/Parcel;)V

    .line 908
    .restart local v3    # "span":Ljava/lang/Object;
    nop

    .line 1029
    :goto_fc
    invoke-static {p1, v2, v3}, Landroid/text/TextUtils;->-$$Nest$smreadSpan(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 1030
    .end local v3    # "span":Ljava/lang/Object;
    goto/16 :goto_15

    nop

    :pswitch_data_102
    .packed-switch 0x1
        :pswitch_f6
        :pswitch_f0
        :pswitch_ea
        :pswitch_e4
        :pswitch_de
        :pswitch_d8
        :pswitch_d2
        :pswitch_cc
        :pswitch_c6
        :pswitch_c0
        :pswitch_ba
        :pswitch_b4
        :pswitch_ae
        :pswitch_a8
        :pswitch_a2
        :pswitch_9c
        :pswitch_95
        :pswitch_8e
        :pswitch_87
        :pswitch_80
        :pswitch_79
        :pswitch_72
        :pswitch_6b
        :pswitch_64
        :pswitch_5d
        :pswitch_56
        :pswitch_4f
        :pswitch_48
        :pswitch_41
        :pswitch_39
    .end packed-switch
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

    .line 879
    invoke-virtual {p0, p1}, Landroid/text/TextUtils$1;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Ljava/lang/CharSequence;
    .registers 3
    .param p1, "size"    # I

    .line 1037
    new-array v0, p1, [Ljava/lang/CharSequence;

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

    .line 879
    invoke-virtual {p0, p1}, Landroid/text/TextUtils$1;->newArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
