.class public final Lcom/android/server/am/HostingRecord;
.super Ljava/lang/Object;
.source "HostingRecord.java"


# static fields
.field private static final APP_ZYGOTE:I = 0x2

.field public static final HOSTING_TYPE_ACTIVITY:Ljava/lang/String; = "activity"

.field public static final HOSTING_TYPE_ADDED_APPLICATION:Ljava/lang/String; = "added application"

.field public static final HOSTING_TYPE_BACKUP:Ljava/lang/String; = "backup"

.field public static final HOSTING_TYPE_BROADCAST:Ljava/lang/String; = "broadcast"

.field public static final HOSTING_TYPE_CONTENT_PROVIDER:Ljava/lang/String; = "content provider"

.field public static final HOSTING_TYPE_EMPTY:Ljava/lang/String; = ""

.field public static final HOSTING_TYPE_LINK_FAIL:Ljava/lang/String; = "link fail"

.field public static final HOSTING_TYPE_NEXT_ACTIVITY:Ljava/lang/String; = "next-activity"

.field public static final HOSTING_TYPE_NEXT_TOP_ACTIVITY:Ljava/lang/String; = "next-top-activity"

.field public static final HOSTING_TYPE_ON_HOLD:Ljava/lang/String; = "on-hold"

.field public static final HOSTING_TYPE_RESTART:Ljava/lang/String; = "restart"

.field public static final HOSTING_TYPE_SERVICE:Ljava/lang/String; = "service"

.field public static final HOSTING_TYPE_SYSTEM:Ljava/lang/String; = "system"

.field public static final HOSTING_TYPE_TOP_ACTIVITY:Ljava/lang/String; = "top-activity"

.field private static final REGULAR_ZYGOTE:I = 0x0

.field public static final TRIGGER_TYPE_ALARM:Ljava/lang/String; = "alarm"

.field public static final TRIGGER_TYPE_JOB:Ljava/lang/String; = "job"

.field public static final TRIGGER_TYPE_PUSH_MESSAGE:Ljava/lang/String; = "push_message"

.field public static final TRIGGER_TYPE_PUSH_MESSAGE_OVER_QUOTA:Ljava/lang/String; = "push_message_over_quota"

.field public static final TRIGGER_TYPE_UNKNOWN:Ljava/lang/String; = "unknown"

.field private static final WEBVIEW_ZYGOTE:I = 0x1


# instance fields
.field private final mAction:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mDefiningPackageName:Ljava/lang/String;

.field private final mDefiningProcessName:Ljava/lang/String;

.field private final mDefiningUid:I

.field private mExtraInfo:Ljava/lang/String;

.field private final mHostingName:Ljava/lang/String;

.field private final mHostingType:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mHostingZygote:I

.field private final mIsTopApp:Z

.field private final mTriggerType:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 12
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 118
    const/4 v8, 0x0

    const-string/jumbo v9, "unknown"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ComponentName;)V
    .registers 4
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Landroid/content/ComponentName;

    .line 124
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Landroid/content/ComponentName;I)V

    .line 125
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Landroid/content/ComponentName;I)V
    .registers 5
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Landroid/content/ComponentName;
    .param p3, "hostingZygote"    # I

    .line 154
    invoke-virtual {p2}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 155
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 17
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Landroid/content/ComponentName;
    .param p3, "definingPackageName"    # Ljava/lang/String;
    .param p4, "definingUid"    # I
    .param p5, "definingProcessName"    # Ljava/lang/String;
    .param p6, "triggerType"    # Ljava/lang/String;

    .line 137
    invoke-virtual {p2}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    move v5, p4

    move-object v7, p5

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Landroid/content/ComponentName;
    .param p3, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "triggerType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 129
    invoke-virtual {p2}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ComponentName;Z)V
    .registers 14
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Landroid/content/ComponentName;
    .param p3, "isTopApp"    # Z

    .line 143
    invoke-virtual {p2}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    const-string/jumbo v9, "unknown"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v6, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Ljava/lang/String;

    .line 149
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 150
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 14
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Ljava/lang/String;
    .param p3, "hostingZygote"    # I

    .line 158
    const/4 v8, 0x0

    const-string/jumbo v9, "unknown"

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "hostingName"    # Ljava/lang/String;
    .param p3, "hostingZygote"    # I
    .param p4, "definingPackageName"    # Ljava/lang/String;
    .param p5, "definingUid"    # I
    .param p6, "isTopApp"    # Z
    .param p7, "definingProcessName"    # Ljava/lang/String;
    .param p8, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p9, "triggerType"    # Ljava/lang/String;

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    .line 167
    iput-object p2, p0, Lcom/android/server/am/HostingRecord;->mHostingName:Ljava/lang/String;

    .line 168
    iput p3, p0, Lcom/android/server/am/HostingRecord;->mHostingZygote:I

    .line 169
    iput-object p4, p0, Lcom/android/server/am/HostingRecord;->mDefiningPackageName:Ljava/lang/String;

    .line 170
    iput p5, p0, Lcom/android/server/am/HostingRecord;->mDefiningUid:I

    .line 171
    iput-boolean p6, p0, Lcom/android/server/am/HostingRecord;->mIsTopApp:Z

    .line 172
    iput-object p7, p0, Lcom/android/server/am/HostingRecord;->mDefiningProcessName:Ljava/lang/String;

    .line 173
    iput-object p8, p0, Lcom/android/server/am/HostingRecord;->mAction:Ljava/lang/String;

    .line 174
    iput-object p9, p0, Lcom/android/server/am/HostingRecord;->mTriggerType:Ljava/lang/String;

    .line 175
    return-void
.end method

.method public static byAppZygote(Landroid/content/ComponentName;Ljava/lang/String;ILjava/lang/String;)Lcom/android/server/am/HostingRecord;
    .registers 15
    .param p0, "hostingName"    # Landroid/content/ComponentName;
    .param p1, "definingPackageName"    # Ljava/lang/String;
    .param p2, "definingUid"    # I
    .param p3, "definingProcessName"    # Ljava/lang/String;

    .line 282
    new-instance v10, Lcom/android/server/am/HostingRecord;

    invoke-virtual {p0}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    const-string/jumbo v9, "unknown"

    const-string v1, ""

    const/4 v3, 0x2

    const/4 v6, 0x0

    move-object v0, v10

    move-object v4, p1

    move v5, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v10
.end method

.method public static byWebviewZygote(Landroid/content/ComponentName;Ljava/lang/String;ILjava/lang/String;)Lcom/android/server/am/HostingRecord;
    .registers 15
    .param p0, "hostingName"    # Landroid/content/ComponentName;
    .param p1, "definingPackageName"    # Ljava/lang/String;
    .param p2, "definingUid"    # I
    .param p3, "definingProcessName"    # Ljava/lang/String;

    .line 268
    new-instance v10, Lcom/android/server/am/HostingRecord;

    invoke-virtual {p0}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    const-string/jumbo v9, "unknown"

    const-string v1, ""

    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v0, v10

    move-object v4, p1

    move v5, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v10
.end method

.method public static getHostingTypeIdStatsd(Ljava/lang/String;)I
    .registers 16
    .param p0, "hostingType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 307
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/16 v5, 0x8

    const/4 v6, 0x2

    const/4 v7, 0x6

    const/4 v8, 0x7

    const/16 v9, 0xb

    const/16 v10, 0xd

    const/16 v11, 0x9

    const/4 v12, 0x4

    const/4 v13, 0x1

    const/16 v14, 0xa

    sparse-switch v0, :sswitch_data_cc

    :cond_1b
    goto/16 :goto_b6

    :sswitch_1d
    const-string/jumbo v0, "service"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v14

    goto/16 :goto_b7

    :sswitch_29
    const-string v0, "added application"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v13

    goto/16 :goto_b7

    :sswitch_34
    const-string v0, "content provider"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v12

    goto/16 :goto_b7

    :sswitch_3f
    const-string/jumbo v0, "restart"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v11

    goto/16 :goto_b7

    :sswitch_4b
    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v10

    goto/16 :goto_b7

    :sswitch_56
    const-string/jumbo v0, "system"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v9

    goto :goto_b7

    :sswitch_61
    const-string/jumbo v0, "next-activity"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v8

    goto :goto_b7

    :sswitch_6c
    const-string/jumbo v0, "on-hold"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v7

    goto :goto_b7

    :sswitch_77
    const-string v0, "backup"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v6

    goto :goto_b7

    :sswitch_81
    const-string/jumbo v0, "next-top-activity"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v5

    goto :goto_b7

    :sswitch_8c
    const-string v0, "broadcast"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v4

    goto :goto_b7

    :sswitch_96
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v3

    goto :goto_b7

    :sswitch_a0
    const-string/jumbo v0, "link fail"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v2

    goto :goto_b7

    :sswitch_ab
    const-string/jumbo v0, "top-activity"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v1

    goto :goto_b7

    :goto_b6
    const/4 v0, -0x1

    :goto_b7
    packed-switch v0, :pswitch_data_106

    .line 337
    return v3

    .line 335
    :pswitch_bb
    const/16 v0, 0xe

    return v0

    .line 333
    :pswitch_be
    return v10

    .line 331
    :pswitch_bf
    return v1

    .line 329
    :pswitch_c0
    return v9

    .line 327
    :pswitch_c1
    return v14

    .line 325
    :pswitch_c2
    return v11

    .line 323
    :pswitch_c3
    return v5

    .line 321
    :pswitch_c4
    return v8

    .line 319
    :pswitch_c5
    return v7

    .line 317
    :pswitch_c6
    return v2

    .line 315
    :pswitch_c7
    return v12

    .line 313
    :pswitch_c8
    return v4

    .line 311
    :pswitch_c9
    return v6

    .line 309
    :pswitch_ca
    return v13

    nop

    :sswitch_data_cc
    .sparse-switch
        -0x66e29b79 -> :sswitch_ab
        -0x644efc7c -> :sswitch_a0
        -0x62b40cf1 -> :sswitch_96
        -0x607e173f -> :sswitch_8c
        -0x5af75edf -> :sswitch_81
        -0x533f8a3e -> :sswitch_77
        -0x51cc2413 -> :sswitch_6c
        -0x50ce7357 -> :sswitch_61
        -0x34e38dd1 -> :sswitch_56
        0x0 -> :sswitch_4b
        0x416a9e0f -> :sswitch_3f
        0x548ba9b8 -> :sswitch_34
        0x61951230 -> :sswitch_29
        0x7643c6b5 -> :sswitch_1d
    .end sparse-switch

    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_ca
        :pswitch_c9
        :pswitch_c8
        :pswitch_c7
        :pswitch_c6
        :pswitch_c5
        :pswitch_c4
        :pswitch_c3
        :pswitch_c2
        :pswitch_c1
        :pswitch_c0
        :pswitch_bf
        :pswitch_be
        :pswitch_bb
    .end packed-switch
.end method

.method public static getTriggerTypeForStatsd(Ljava/lang/String;)I
    .registers 6
    .param p0, "triggerType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 347
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_42

    :cond_b
    goto :goto_37

    :sswitch_c
    const-string/jumbo v0, "push_message"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v4

    goto :goto_38

    :sswitch_17
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v3

    goto :goto_38

    :sswitch_21
    const-string/jumbo v0, "job"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v2

    goto :goto_38

    :sswitch_2c
    const-string/jumbo v0, "push_message_over_quota"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v1

    goto :goto_38

    :goto_37
    const/4 v0, -0x1

    :goto_38
    packed-switch v0, :pswitch_data_54

    .line 357
    return v3

    .line 355
    :pswitch_3c
    const/4 v0, 0x4

    return v0

    .line 353
    :pswitch_3e
    return v2

    .line 351
    :pswitch_3f
    return v1

    .line 349
    :pswitch_40
    return v4

    nop

    :sswitch_data_42
    .sparse-switch
        -0x77443836 -> :sswitch_2c
        0x19bbd -> :sswitch_21
        0x5897a51 -> :sswitch_17
        0x28839be2 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3c
    .end packed-switch
.end method

.method private static isTypeActivity(Ljava/lang/String;)Z
    .registers 2
    .param p0, "hostingType"    # Ljava/lang/String;

    .line 362
    const-string v0, "activity"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_29

    .line 363
    const-string/jumbo v0, "next-activity"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_29

    .line 364
    const-string/jumbo v0, "next-top-activity"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_29

    .line 365
    const-string/jumbo v0, "top-activity"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_29

    :cond_27
    const/4 v0, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 v0, 0x1

    .line 362
    :goto_2a
    return v0
.end method


# virtual methods
.method public getAction()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mAction:Ljava/lang/String;

    return-object v0
.end method

.method public getDefiningPackageName()Ljava/lang/String;
    .registers 2

    .line 234
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mDefiningPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getDefiningProcessName()Ljava/lang/String;
    .registers 2

    .line 244
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mDefiningProcessName:Ljava/lang/String;

    return-object v0
.end method

.method public getDefiningUid()I
    .registers 2

    .line 224
    iget v0, p0, Lcom/android/server/am/HostingRecord;->mDefiningUid:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 210
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mHostingName:Ljava/lang/String;

    return-object v0
.end method

.method public getTriggerType()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mTriggerType:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    return-object v0
.end method

.method public isTopApp()Z
    .registers 2

    .line 214
    iget-boolean v0, p0, Lcom/android/server/am/HostingRecord;->mIsTopApp:Z

    return v0
.end method

.method public isTypeActivity()Z
    .registers 2

    .line 369
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/am/HostingRecord;->isTypeActivity(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setExtraInfo(Ljava/lang/String;)V
    .registers 3
    .param p1, "info"    # Ljava/lang/String;

    .line 179
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    if-eqz v0, :cond_6

    .line 180
    iput-object p1, p0, Lcom/android/server/am/HostingRecord;->mExtraInfo:Ljava/lang/String;

    .line 182
    :cond_6
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    .line 187
    .local v0, "info":Ljava/lang/String;
    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    if-nez v1, :cond_7

    .line 188
    return-object v0

    .line 191
    :cond_7
    iget-object v1, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_56

    :cond_10
    goto :goto_30

    :sswitch_11
    const-string/jumbo v2, "service"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x2

    goto :goto_31

    :sswitch_1c
    const-string v2, "content provider"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_31

    :sswitch_26
    const-string v2, "broadcast"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    goto :goto_31

    :goto_30
    const/4 v1, -0x1

    :goto_31
    packed-switch v1, :pswitch_data_64

    .line 199
    iget-object v0, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    goto :goto_55

    .line 195
    :pswitch_37
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/server/am/HostingRecord;->mHostingType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/am/HostingRecord;->mExtraInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 196
    nop

    .line 201
    :goto_55
    return-object v0

    :sswitch_data_56
    .sparse-switch
        -0x607e173f -> :sswitch_26
        0x548ba9b8 -> :sswitch_1c
        0x7643c6b5 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_37
        :pswitch_37
        :pswitch_37
    .end packed-switch
.end method

.method public usesAppZygote()Z
    .registers 3

    .line 291
    iget v0, p0, Lcom/android/server/am/HostingRecord;->mHostingZygote:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public usesWebviewZygote()Z
    .registers 3

    .line 298
    iget v0, p0, Lcom/android/server/am/HostingRecord;->mHostingZygote:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method
