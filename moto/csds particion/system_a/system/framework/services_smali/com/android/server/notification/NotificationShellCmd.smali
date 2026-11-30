.class public Lcom/android/server/notification/NotificationShellCmd;
.super Landroid/os/ShellCommand;
.source "NotificationShellCmd.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/NotificationShellCmd$ShellNls;
    }
.end annotation


# static fields
.field public static final CHANNEL_ID:Ljava/lang/String; = "shell_cmd"

.field public static final CHANNEL_IMP:I = 0x3

.field public static final CHANNEL_NAME:Ljava/lang/String; = "Shell command"

.field public static final NOTIFICATION_ID:I = 0x7e4

.field private static final NOTIFY_USAGE:Ljava/lang/String; = "usage: cmd notification post [flags] <tag> <text>\n\nflags:\n  -h|--help\n  -v|--verbose\n  -t|--title <text>\n  -i|--icon <iconspec>\n  -I|--large-icon <iconspec>\n  -S|--style <style> [styleargs]\n  -c|--content-intent <intentspec>\n\nstyles: (default none)\n  bigtext\n  bigpicture --picture <iconspec>\n  inbox --line <text> --line <text> ...\n  messaging --conversation <title> --message <who>:<text> ...\n  media\n\nan <iconspec> is one of\n  file:///data/local/tmp/<img.png>\n  content://<provider>/<path>\n  @[<package>:]drawable/<img>\n  data:base64,<B64DATA==>\n\nan <intentspec> is (broadcast|service|activity) <args>\n  <args> are as described in `am start`"

.field private static final TAG:Ljava/lang/String; = "NotifShellCmd"

.field private static final USAGE:Ljava/lang/String; = "usage: cmd notification SUBCMD [args]\n\nSUBCMDs:\n  allow_listener COMPONENT [user_id (current user if not specified)]\n  disallow_listener COMPONENT [user_id (current user if not specified)]\n  allow_assistant COMPONENT [user_id (current user if not specified)]\n  remove_assistant COMPONENT [user_id (current user if not specified)]\n  set_dnd [on|none (same as on)|priority|alarms|all|off (same as all)]\n  allow_dnd PACKAGE [user_id (current user if not specified)]\n  disallow_dnd PACKAGE [user_id (current user if not specified)]\n  reset_assistant_user_set [user_id (current user if not specified)]\n  get_approved_assistant [user_id (current user if not specified)]\n  post [--help | flags] TAG TEXT\n  set_bubbles PACKAGE PREFERENCE (0=none 1=all 2=selected) [user_id (current user if not specified)]\n  set_bubbles_channel PACKAGE CHANNEL_ID ALLOW [user_id (current user if not specified)]\n  list\n  get <notification-key>\n  snooze --for <msec> <notification-key>\n  unsnooze <notification-key>\n"


# instance fields
.field private final mBinderService:Landroid/app/INotificationManager;

.field private final mDirectService:Lcom/android/server/notification/NotificationManagerService;

.field private final mPm:Landroid/content/pm/PackageManager;


# direct methods
.method public constructor <init>(Lcom/android/server/notification/NotificationManagerService;)V
    .registers 3
    .param p1, "service"    # Lcom/android/server/notification/NotificationManagerService;

    .line 121
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    .line 123
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationManagerService;->getBinderService()Landroid/app/INotificationManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    .line 124
    iget-object v0, p0, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/NotificationShellCmd;->mPm:Landroid/content/pm/PackageManager;

    .line 125
    return-void
.end method

.method private doNotify(Ljava/io/PrintWriter;Ljava/lang/String;I)I
    .registers 32
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingUid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 479
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v10, p2

    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v11

    .line 480
    .local v11, "context":Landroid/content/Context;
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    .line 481
    .local v12, "res":Landroid/content/res/Resources;
    new-instance v0, Landroid/app/Notification$Builder;

    const-string/jumbo v3, "shell_cmd"

    invoke-direct {v0, v11, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    move-object v13, v0

    .line 484
    .local v13, "builder":Landroid/app/Notification$Builder;
    const/4 v0, 0x0

    .line 485
    .local v0, "verbose":Z
    const/4 v3, 0x0

    .line 486
    .local v3, "bigPictureStyle":Landroid/app/Notification$BigPictureStyle;
    const/4 v4, 0x0

    .line 487
    .local v4, "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    const/4 v5, 0x0

    .line 488
    .local v5, "inboxStyle":Landroid/app/Notification$InboxStyle;
    const/4 v6, 0x0

    .line 489
    .local v6, "mediaStyle":Landroid/app/Notification$MediaStyle;
    const/4 v7, 0x0

    .line 491
    .local v7, "messagingStyle":Landroid/app/Notification$MessagingStyle;
    const/4 v8, 0x0

    move v14, v0

    move-object v15, v3

    move-object v9, v4

    move-object/from16 v16, v6

    move-object v6, v8

    move-object v8, v5

    .line 492
    .end local v0    # "verbose":Z
    .end local v3    # "bigPictureStyle":Landroid/app/Notification$BigPictureStyle;
    .end local v4    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .end local v5    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .local v6, "smallIcon":Landroid/graphics/drawable/Icon;
    .local v8, "inboxStyle":Landroid/app/Notification$InboxStyle;
    .local v9, "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .local v14, "verbose":Z
    .local v15, "bigPictureStyle":Landroid/app/Notification$BigPictureStyle;
    .local v16, "mediaStyle":Landroid/app/Notification$MediaStyle;
    :goto_27
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .local v5, "opt":Ljava/lang/String;
    const-string/jumbo v3, "usage: cmd notification post [flags] <tag> <text>\n\nflags:\n  -h|--help\n  -v|--verbose\n  -t|--title <text>\n  -i|--icon <iconspec>\n  -I|--large-icon <iconspec>\n  -S|--style <style> [styleargs]\n  -c|--content-intent <intentspec>\n\nstyles: (default none)\n  bigtext\n  bigpicture --picture <iconspec>\n  inbox --line <text> --line <text> ...\n  messaging --conversation <title> --message <who>:<text> ...\n  media\n\nan <iconspec> is one of\n  file:///data/local/tmp/<img.png>\n  content://<provider>/<path>\n  @[<package>:]drawable/<img>\n  data:base64,<B64DATA==>\n\nan <intentspec> is (broadcast|service|activity) <args>\n  <args> are as described in `am start`"

    if-eqz v0, :cond_4c7

    .line 493
    const/4 v0, 0x0

    .line 494
    .local v0, "large":Z
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v18

    const/16 v19, 0x3

    const/16 v20, 0x4

    sparse-switch v18, :sswitch_data_5aa

    :cond_3d
    goto/16 :goto_19d

    :sswitch_3f
    const-string/jumbo v4, "large-icon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x9

    goto/16 :goto_19e

    :sswitch_4c
    const-string v4, "--verbose"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x1

    goto/16 :goto_19e

    :sswitch_57
    const-string v4, "--line"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x18

    goto/16 :goto_19e

    :sswitch_63
    const-string v4, "--icon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xb

    goto/16 :goto_19e

    :sswitch_6f
    const-string v4, "--help"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x1c

    goto/16 :goto_19e

    :sswitch_7b
    const-string v4, "--bigtext"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x15

    goto/16 :goto_19e

    :sswitch_87
    const-string v4, "--bigText"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x14

    goto/16 :goto_19e

    :sswitch_93
    const-string v4, "--largeicon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x7

    goto/16 :goto_19e

    :sswitch_9e
    const-string v4, "--intent"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x10

    goto/16 :goto_19e

    :sswitch_aa
    const-string v4, "--picture"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x17

    goto/16 :goto_19e

    :sswitch_b6
    const-string/jumbo v4, "largeicon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x8

    goto/16 :goto_19e

    :sswitch_c3
    const-string v4, "--content-intent"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xe

    goto/16 :goto_19e

    :sswitch_cf
    const-string v4, "--big-text"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x16

    goto/16 :goto_19e

    :sswitch_db
    const-string/jumbo v4, "title"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    move/from16 v4, v20

    goto/16 :goto_19e

    :sswitch_e8
    const-string v4, "--wtf"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x1d

    goto/16 :goto_19e

    :sswitch_f4
    const-string/jumbo v4, "icon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xc

    goto/16 :goto_19e

    :sswitch_101
    const-string v4, "-v"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x0

    goto/16 :goto_19e

    :sswitch_10c
    const-string v4, "-t"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x2

    goto/16 :goto_19e

    :sswitch_117
    const-string v4, "-i"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xa

    goto/16 :goto_19e

    :sswitch_123
    const-string v4, "-h"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x1b

    goto/16 :goto_19e

    :sswitch_12f
    const-string v4, "-c"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xd

    goto/16 :goto_19e

    :sswitch_13b
    const-string v4, "-S"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x12

    goto :goto_19e

    :sswitch_146
    const-string v4, "-I"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x5

    goto :goto_19e

    :sswitch_150
    const-string v4, "--large-icon"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/4 v4, 0x6

    goto :goto_19e

    :sswitch_15a
    const-string v4, "--conversation"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x1a

    goto :goto_19e

    :sswitch_165
    const-string/jumbo v4, "intent"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x11

    goto :goto_19e

    :sswitch_171
    const-string v4, "content-intent"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0xf

    goto :goto_19e

    :sswitch_17c
    const-string v4, "--title"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    move/from16 v4, v19

    goto :goto_19e

    :sswitch_187
    const-string v4, "--style"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x13

    goto :goto_19e

    :sswitch_192
    const-string v4, "--message"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x19

    goto :goto_19e

    :goto_19d
    const/4 v4, -0x1

    :goto_19e
    packed-switch v4, :pswitch_data_624

    .line 654
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 655
    const/4 v3, 0x0

    return v3

    .line 644
    :pswitch_1a6
    if-eqz v7, :cond_1b9

    .line 648
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/app/Notification$MessagingStyle;->setConversationTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$MessagingStyle;

    .line 649
    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    goto/16 :goto_4b2

    .line 645
    :cond_1b9
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "--conversation requires --style messaging"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 626
    :pswitch_1c1
    if-eqz v7, :cond_226

    .line 630
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 631
    .local v3, "arg":Ljava/lang/String;
    const-string v4, ":"

    move/from16 v23, v0

    const/4 v0, 0x2

    .end local v0    # "large":Z
    .local v23, "large":Z
    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 632
    .local v4, "parts":[Ljava/lang/String;
    array-length v0, v4

    move-object/from16 v17, v3

    const/4 v3, 0x1

    .end local v3    # "arg":Ljava/lang/String;
    .local v17, "arg":Ljava/lang/String;
    if-le v0, v3, :cond_1f0

    .line 633
    aget-object v0, v4, v3

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .local v18, "smallIcon":Landroid/graphics/drawable/Icon;
    .local v24, "opt":Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v3, 0x0

    aget-object v3, v4, v3

    invoke-virtual {v7, v0, v5, v6, v3}, Landroid/app/Notification$MessagingStyle;->addMessage(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)Landroid/app/Notification$MessagingStyle;

    move-object/from16 v19, v8

    move-object/from16 v25, v18

    move-object/from16 v21, v24

    move-object/from16 v18, v7

    goto/16 :goto_4b2

    .line 636
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v24    # "opt":Ljava/lang/String;
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :cond_1f0
    move-object/from16 v24, v5

    move-object/from16 v18, v6

    const/4 v3, 0x0

    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v24    # "opt":Ljava/lang/String;
    aget-object v0, v4, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 638
    invoke-virtual {v7}, Landroid/app/Notification$MessagingStyle;->getUserDisplayName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v4

    .end local v4    # "parts":[Ljava/lang/String;
    .local v19, "parts":[Ljava/lang/String;
    const-string v4, "Them"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 640
    invoke-virtual {v7}, Landroid/app/Notification$MessagingStyle;->getMessages()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v22, 0x2

    rem-int/lit8 v4, v4, 0x2

    aget-object v3, v3, v4

    .line 636
    invoke-virtual {v7, v0, v5, v6, v3}, Landroid/app/Notification$MessagingStyle;->addMessage(Ljava/lang/CharSequence;JLjava/lang/CharSequence;)Landroid/app/Notification$MessagingStyle;

    .line 642
    move-object/from16 v19, v8

    move-object/from16 v25, v18

    move-object/from16 v21, v24

    move-object/from16 v18, v7

    goto/16 :goto_4b2

    .line 627
    .end local v17    # "arg":Ljava/lang/String;
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v19    # "parts":[Ljava/lang/String;
    .end local v23    # "large":Z
    .end local v24    # "opt":Ljava/lang/String;
    .restart local v0    # "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :cond_226
    move/from16 v23, v0

    .end local v0    # "large":Z
    .restart local v23    # "large":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "--message requires --style messaging"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 620
    .end local v23    # "large":Z
    .restart local v0    # "large":Z
    :pswitch_230
    move/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v23    # "large":Z
    .restart local v24    # "opt":Ljava/lang/String;
    if-eqz v8, :cond_249

    .line 623
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/app/Notification$InboxStyle;->addLine(Ljava/lang/CharSequence;)Landroid/app/Notification$InboxStyle;

    .line 624
    move-object/from16 v19, v8

    move-object/from16 v25, v18

    move-object/from16 v21, v24

    move-object/from16 v18, v7

    goto/16 :goto_4b2

    .line 621
    :cond_249
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "--line requires --style inbox"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 604
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v23    # "large":Z
    .end local v24    # "opt":Ljava/lang/String;
    .restart local v0    # "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :pswitch_251
    move/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v23    # "large":Z
    .restart local v24    # "opt":Ljava/lang/String;
    if-eqz v15, :cond_2b2

    .line 607
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 608
    .local v0, "pictureSpec":Ljava/lang/String;
    invoke-virtual {v1, v12, v0}, Lcom/android/server/notification/NotificationShellCmd;->parseIcon(Landroid/content/res/Resources;Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    move-result-object v3

    .line 609
    .local v3, "pictureAsIcon":Landroid/graphics/drawable/Icon;
    if-eqz v3, :cond_299

    .line 612
    invoke-virtual {v3, v11}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 613
    .local v4, "d":Landroid/graphics/drawable/Drawable;
    instance-of v5, v4, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v5, :cond_27f

    .line 614
    move-object v5, v4

    check-cast v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/app/Notification$BigPictureStyle;->bigPicture(Landroid/graphics/Bitmap;)Landroid/app/Notification$BigPictureStyle;

    move-object/from16 v19, v8

    move-object/from16 v25, v18

    move-object/from16 v21, v24

    move-object/from16 v18, v7

    goto/16 :goto_4b2

    .line 616
    :cond_27f
    new-instance v5, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v3

    .end local v3    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    .local v17, "pictureAsIcon":Landroid/graphics/drawable/Icon;
    const-string/jumbo v3, "not a bitmap: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 610
    .end local v4    # "d":Landroid/graphics/drawable/Drawable;
    .end local v17    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    .restart local v3    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    :cond_299
    move-object/from16 v17, v3

    .end local v3    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    .restart local v17    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bad picture spec: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 605
    .end local v0    # "pictureSpec":Ljava/lang/String;
    .end local v17    # "pictureAsIcon":Landroid/graphics/drawable/Icon;
    :cond_2b2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "--picture requires --style bigpicture"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 598
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v23    # "large":Z
    .end local v24    # "opt":Ljava/lang/String;
    .local v0, "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :pswitch_2ba
    move/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v23    # "large":Z
    .restart local v24    # "opt":Ljava/lang/String;
    if-eqz v9, :cond_2d3

    .line 601
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 602
    move-object/from16 v19, v8

    move-object/from16 v25, v18

    move-object/from16 v21, v24

    move-object/from16 v18, v7

    goto/16 :goto_4b2

    .line 599
    :cond_2d3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "--bigtext requires --style bigtext"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 564
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v23    # "large":Z
    .end local v24    # "opt":Ljava/lang/String;
    .restart local v0    # "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :pswitch_2db
    move/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    const/4 v3, 0x1

    const/16 v22, 0x2

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v23    # "large":Z
    .restart local v24    # "opt":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 565
    .local v0, "styleSpec":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_65e

    :cond_2f3
    goto :goto_32c

    :sswitch_2f4
    const-string/jumbo v3, "media"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f3

    move/from16 v4, v20

    goto :goto_32d

    :sswitch_300
    const-string/jumbo v3, "inbox"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f3

    move/from16 v4, v22

    goto :goto_32d

    :sswitch_30c
    const-string v4, "bigpicture"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f3

    move v4, v3

    goto :goto_32d

    :sswitch_316
    const-string v3, "bigtext"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f3

    const/4 v4, 0x0

    goto :goto_32d

    :sswitch_320
    const-string/jumbo v3, "messaging"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f3

    move/from16 v4, v19

    goto :goto_32d

    :goto_32c
    const/4 v4, -0x1

    :goto_32d
    packed-switch v4, :pswitch_data_674

    .line 593
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "unrecognized notification style: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 589
    :pswitch_348
    new-instance v3, Landroid/app/Notification$MediaStyle;

    invoke-direct {v3}, Landroid/app/Notification$MediaStyle;-><init>()V

    .line 590
    .end local v16    # "mediaStyle":Landroid/app/Notification$MediaStyle;
    .local v3, "mediaStyle":Landroid/app/Notification$MediaStyle;
    invoke-virtual {v13, v3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 591
    move-object/from16 v16, v3

    goto :goto_39d

    .line 579
    .end local v3    # "mediaStyle":Landroid/app/Notification$MediaStyle;
    .restart local v16    # "mediaStyle":Landroid/app/Notification$MediaStyle;
    :pswitch_353
    const-string v3, "You"

    .line 580
    .local v3, "name":Ljava/lang/String;
    const-string v4, "--user"

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_368

    .line 581
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    .line 582
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 584
    :cond_368
    new-instance v4, Landroid/app/Notification$MessagingStyle;

    new-instance v5, Landroid/app/Person$Builder;

    invoke-direct {v5}, Landroid/app/Person$Builder;-><init>()V

    .line 585
    invoke-virtual {v5, v3}, Landroid/app/Person$Builder;->setName(Ljava/lang/CharSequence;)Landroid/app/Person$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Person$Builder;->build()Landroid/app/Person;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/app/Notification$MessagingStyle;-><init>(Landroid/app/Person;)V

    move-object v7, v4

    .line 586
    invoke-virtual {v13, v7}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 587
    goto :goto_39d

    .line 575
    .end local v3    # "name":Ljava/lang/String;
    :pswitch_37f
    new-instance v3, Landroid/app/Notification$InboxStyle;

    invoke-direct {v3}, Landroid/app/Notification$InboxStyle;-><init>()V

    move-object v8, v3

    .line 576
    invoke-virtual {v13, v8}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 577
    goto :goto_39d

    .line 571
    :pswitch_389
    new-instance v3, Landroid/app/Notification$BigPictureStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigPictureStyle;-><init>()V

    move-object v15, v3

    .line 572
    invoke-virtual {v13, v15}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 573
    goto :goto_39d

    .line 567
    :pswitch_393
    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    move-object v9, v3

    .line 568
    invoke-virtual {v13, v9}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 569
    nop

    .line 596
    :goto_39d
    move-object/from16 v6, v18

    move-object/from16 v21, v24

    goto/16 :goto_4c5

    .line 532
    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v23    # "large":Z
    .end local v24    # "opt":Ljava/lang/String;
    .local v0, "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    :pswitch_3a3
    move/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v18, v6

    const/4 v3, 0x1

    const/16 v22, 0x2

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v23    # "large":Z
    .restart local v24    # "opt":Ljava/lang/String;
    const/4 v0, 0x0

    .line 533
    .local v0, "intentKind":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v5

    const-string v6, "broadcast"

    const-string/jumbo v3, "service"

    sparse-switch v5, :sswitch_data_682

    :cond_3bd
    goto :goto_3d9

    :sswitch_3be
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3bd

    const/4 v4, 0x1

    goto :goto_3da

    :sswitch_3c6
    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3bd

    const/4 v4, 0x0

    goto :goto_3da

    :sswitch_3ce
    const-string v5, "activity"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3bd

    move/from16 v4, v22

    goto :goto_3da

    :goto_3d9
    const/4 v4, -0x1

    :goto_3da
    packed-switch v4, :pswitch_data_690

    goto :goto_3e2

    .line 537
    :pswitch_3de
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 539
    :goto_3e2
    const/4 v4, 0x0

    invoke-static {v1, v4}, Landroid/content/Intent;->parseCommandArgs(Landroid/os/ShellCommand;Landroid/content/Intent$CommandOptionHandler;)Landroid/content/Intent;

    move-result-object v5

    .line 540
    .local v5, "intent":Landroid/content/Intent;
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    if-nez v4, :cond_40f

    .line 542
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v7

    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .local v19, "messagingStyle":Landroid/app/Notification$MessagingStyle;
    const-string/jumbo v7, "xyz:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v20, v8

    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .local v20, "inboxStyle":Landroid/app/Notification$InboxStyle;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto :goto_413

    .line 540
    .end local v19    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v20    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :cond_40f
    move-object/from16 v19, v7

    move-object/from16 v20, v8

    .line 545
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v19    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v20    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :goto_413
    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/high16 v6, 0xc000000

    if-eqz v4, :cond_42d

    .line 546
    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v4, 0x0

    invoke-static {v11, v4, v5, v6, v3}, Landroid/app/PendingIntent;->getBroadcastAsUser(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/UserHandle;)Landroid/app/PendingIntent;

    move-result-object v3

    move-object/from16 v17, v5

    move-object/from16 v25, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v21, v24

    .local v3, "pi":Landroid/app/PendingIntent;
    goto :goto_458

    .line 550
    .end local v3    # "pi":Landroid/app/PendingIntent;
    :cond_42d
    const/4 v4, 0x0

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_443

    .line 551
    invoke-static {v11, v4, v5, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    move-object/from16 v17, v5

    move-object/from16 v25, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v21, v24

    .restart local v3    # "pi":Landroid/app/PendingIntent;
    goto :goto_458

    .line 555
    .end local v3    # "pi":Landroid/app/PendingIntent;
    :cond_443
    const/4 v7, 0x0

    sget-object v8, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v4, 0x0

    const/high16 v6, 0xc000000

    move-object v3, v11

    move-object/from16 v17, v5

    move-object/from16 v21, v24

    .end local v5    # "intent":Landroid/content/Intent;
    .end local v24    # "opt":Ljava/lang/String;
    .local v17, "intent":Landroid/content/Intent;
    .local v21, "opt":Ljava/lang/String;
    move-object/from16 v25, v18

    .end local v18    # "smallIcon":Landroid/graphics/drawable/Icon;
    .local v25, "smallIcon":Landroid/graphics/drawable/Icon;
    move-object/from16 v18, v19

    .end local v19    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .local v18, "messagingStyle":Landroid/app/Notification$MessagingStyle;
    move-object/from16 v19, v20

    .end local v20    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .local v19, "inboxStyle":Landroid/app/Notification$InboxStyle;
    invoke-static/range {v3 .. v8}, Landroid/app/PendingIntent;->getActivityAsUser(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/Bundle;Landroid/os/UserHandle;)Landroid/app/PendingIntent;

    move-result-object v3

    .line 560
    .restart local v3    # "pi":Landroid/app/PendingIntent;
    :goto_458
    invoke-virtual {v13, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 561
    goto :goto_4b2

    .line 494
    .end local v3    # "pi":Landroid/app/PendingIntent;
    .end local v17    # "intent":Landroid/content/Intent;
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v21    # "opt":Ljava/lang/String;
    .end local v23    # "large":Z
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .local v0, "large":Z
    .local v5, "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :pswitch_45c
    move/from16 v23, v0

    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v23    # "large":Z
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    goto :goto_472

    .line 509
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v21    # "opt":Ljava/lang/String;
    .end local v23    # "large":Z
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v0    # "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :pswitch_467
    move/from16 v23, v0

    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v23    # "large":Z
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    const/4 v0, 0x1

    .line 514
    .end local v23    # "large":Z
    .restart local v0    # "large":Z
    :goto_472
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 515
    .local v3, "iconSpec":Ljava/lang/String;
    invoke-virtual {v1, v12, v3}, Lcom/android/server/notification/NotificationShellCmd;->parseIcon(Landroid/content/res/Resources;Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    move-result-object v4

    .line 516
    .local v4, "icon":Landroid/graphics/drawable/Icon;
    if-nez v4, :cond_492

    .line 517
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "error: invalid icon: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 518
    const/4 v5, -0x1

    return v5

    .line 520
    :cond_492
    if-eqz v0, :cond_499

    .line 521
    invoke-virtual {v13, v4}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 522
    const/4 v0, 0x0

    goto :goto_4b2

    .line 524
    :cond_499
    move-object v5, v4

    .line 526
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .local v5, "smallIcon":Landroid/graphics/drawable/Icon;
    move-object v6, v5

    move-object/from16 v7, v18

    move-object/from16 v8, v19

    goto :goto_4c5

    .line 502
    .end local v3    # "iconSpec":Ljava/lang/String;
    .end local v4    # "icon":Landroid/graphics/drawable/Icon;
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v21    # "opt":Ljava/lang/String;
    .local v5, "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :pswitch_4a0
    move/from16 v23, v0

    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v23    # "large":Z
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 503
    nop

    .line 657
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v21    # "opt":Ljava/lang/String;
    .end local v23    # "large":Z
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :goto_4b2
    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move-object/from16 v6, v25

    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    goto :goto_4c5

    .line 497
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v21    # "opt":Ljava/lang/String;
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v0    # "large":Z
    .restart local v5    # "opt":Ljava/lang/String;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    :pswitch_4b9
    move/from16 v23, v0

    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .end local v0    # "large":Z
    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v23    # "large":Z
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    const/4 v0, 0x1

    .line 498
    .end local v14    # "verbose":Z
    .local v0, "verbose":Z
    move v14, v0

    .line 657
    .end local v0    # "verbose":Z
    .end local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .end local v23    # "large":Z
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v14    # "verbose":Z
    :goto_4c5
    goto/16 :goto_27

    .line 659
    .end local v21    # "opt":Ljava/lang/String;
    .restart local v5    # "opt":Ljava/lang/String;
    :cond_4c7
    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    const/4 v4, 0x0

    .end local v5    # "opt":Ljava/lang/String;
    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v7    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .end local v8    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v18    # "messagingStyle":Landroid/app/Notification$MessagingStyle;
    .restart local v19    # "inboxStyle":Landroid/app/Notification$InboxStyle;
    .restart local v21    # "opt":Ljava/lang/String;
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v8

    .line 660
    .local v8, "tag":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v7

    .line 661
    .local v7, "text":Ljava/lang/String;
    if-eqz v8, :cond_59d

    if-nez v7, :cond_4e5

    move-object/from16 v24, v7

    move-object v5, v8

    move-object/from16 v22, v9

    move-object/from16 v20, v25

    goto/16 :goto_5a4

    .line 666
    :cond_4e5
    invoke-virtual {v13, v7}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 668
    move-object/from16 v6, v25

    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    if-nez v6, :cond_4f3

    .line 670
    const v0, 0x1080077

    invoke-virtual {v13, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    goto :goto_4f6

    .line 672
    :cond_4f3
    invoke-virtual {v13, v6}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 675
    :goto_4f6
    move/from16 v5, p3

    invoke-virtual {v1, v10, v5}, Lcom/android/server/notification/NotificationShellCmd;->ensureChannel(Ljava/lang/String;I)V

    .line 677
    invoke-virtual {v13}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    .line 678
    .local v3, "n":Landroid/app/Notification;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "posting:\n  "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "posting: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "NotificationManager"

    invoke-static {v4, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    .line 682
    invoke-static/range {p3 .. p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v17

    .line 681
    const/16 v22, 0x7e4

    move-object/from16 v23, v3

    .end local v3    # "n":Landroid/app/Notification;
    .local v23, "n":Landroid/app/Notification;
    move-object v3, v0

    move-object/from16 v4, p2

    move-object/from16 v5, p2

    move-object/from16 v20, v6

    .end local v6    # "smallIcon":Landroid/graphics/drawable/Icon;
    .local v20, "smallIcon":Landroid/graphics/drawable/Icon;
    move-object v6, v8

    move-object/from16 v24, v7

    .end local v7    # "text":Ljava/lang/String;
    .local v24, "text":Ljava/lang/String;
    move/from16 v7, v22

    move-object/from16 v26, v8

    .end local v8    # "tag":Ljava/lang/String;
    .local v26, "tag":Ljava/lang/String;
    move-object/from16 v8, v23

    move-object/from16 v22, v9

    .end local v9    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .local v22, "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    move/from16 v9, v17

    invoke-interface/range {v3 .. v9}, Landroid/app/INotificationManager;->enqueueNotificationWithTag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/Notification;I)V

    .line 684
    if-eqz v14, :cond_599

    .line 685
    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    .line 686
    invoke-static/range {p3 .. p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 685
    const/16 v4, 0x7e4

    move-object/from16 v5, v26

    .end local v26    # "tag":Ljava/lang/String;
    .local v5, "tag":Ljava/lang/String;
    invoke-virtual {v0, v10, v5, v4, v3}, Lcom/android/server/notification/NotificationManagerService;->findNotificationLocked(Ljava/lang/String;Ljava/lang/String;II)Lcom/android/server/notification/NotificationRecord;

    move-result-object v0

    .line 687
    .local v0, "nr":Lcom/android/server/notification/NotificationRecord;
    const/4 v3, 0x3

    move/from16 v27, v3

    move-object v3, v0

    move/from16 v0, v27

    .local v0, "tries":I
    .local v3, "nr":Lcom/android/server/notification/NotificationRecord;
    :goto_562
    add-int/lit8 v6, v0, -0x1

    .end local v0    # "tries":I
    .local v6, "tries":I
    if-lez v0, :cond_582

    .line 688
    if-eqz v3, :cond_569

    goto :goto_582

    .line 690
    :cond_569
    :try_start_569
    const-string/jumbo v0, "waiting for notification to post..."

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 691
    const-wide/16 v7, 0x1f4

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_574
    .catch Ljava/lang/InterruptedException; {:try_start_569 .. :try_end_574} :catch_575

    .line 693
    goto :goto_576

    .line 692
    :catch_575
    move-exception v0

    .line 694
    :goto_576
    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    .line 695
    invoke-static/range {p3 .. p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v7

    .line 694
    invoke-virtual {v0, v10, v5, v4, v7}, Lcom/android/server/notification/NotificationManagerService;->findNotificationLocked(Ljava/lang/String;Ljava/lang/String;II)Lcom/android/server/notification/NotificationRecord;

    move-result-object v3

    move v0, v6

    goto :goto_562

    .line 697
    .end local v6    # "tries":I
    :cond_582
    :goto_582
    if-nez v3, :cond_58c

    .line 698
    const-string/jumbo v0, "warning: couldn\'t find notification after enqueueing"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v4, 0x0

    goto :goto_59c

    .line 700
    :cond_58c
    const-string/jumbo v0, "posted: "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 701
    const-string v0, "  "

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v0, v11, v4}, Lcom/android/server/notification/NotificationRecord;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/content/Context;Z)V

    goto :goto_59c

    .line 684
    .end local v3    # "nr":Lcom/android/server/notification/NotificationRecord;
    .end local v5    # "tag":Ljava/lang/String;
    .restart local v26    # "tag":Ljava/lang/String;
    :cond_599
    move-object/from16 v5, v26

    const/4 v4, 0x0

    .line 705
    .end local v26    # "tag":Ljava/lang/String;
    .restart local v5    # "tag":Ljava/lang/String;
    :goto_59c
    return v4

    .line 661
    .end local v5    # "tag":Ljava/lang/String;
    .end local v20    # "smallIcon":Landroid/graphics/drawable/Icon;
    .end local v22    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .end local v23    # "n":Landroid/app/Notification;
    .end local v24    # "text":Ljava/lang/String;
    .restart local v7    # "text":Ljava/lang/String;
    .restart local v8    # "tag":Ljava/lang/String;
    .restart local v9    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .restart local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    :cond_59d
    move-object/from16 v24, v7

    move-object v5, v8

    move-object/from16 v22, v9

    move-object/from16 v20, v25

    .line 662
    .end local v7    # "text":Ljava/lang/String;
    .end local v8    # "tag":Ljava/lang/String;
    .end local v9    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .end local v25    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v5    # "tag":Ljava/lang/String;
    .restart local v20    # "smallIcon":Landroid/graphics/drawable/Icon;
    .restart local v22    # "bigTextStyle":Landroid/app/Notification$BigTextStyle;
    .restart local v24    # "text":Ljava/lang/String;
    :goto_5a4
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 663
    const/4 v0, -0x1

    return v0

    nop

    :sswitch_data_5aa
    .sparse-switch
        -0x74789999 -> :sswitch_192
        -0x603263ef -> :sswitch_187
        -0x60295f48 -> :sswitch_17c
        -0x4821dd90 -> :sswitch_171
        -0x468ec964 -> :sswitch_165
        -0x32dd8ddd -> :sswitch_15a
        -0x2bc1295 -> :sswitch_150
        0x5bc -> :sswitch_146
        0x5c6 -> :sswitch_13b
        0x5d6 -> :sswitch_12f
        0x5db -> :sswitch_123
        0x5dc -> :sswitch_117
        0x5e7 -> :sswitch_10c
        0x5e9 -> :sswitch_101
        0x313c79 -> :sswitch_f4
        0x2906389 -> :sswitch_e8
        0x6942258 -> :sswitch_db
        0x2a056f7a -> :sswitch_cf
        0x2a13d010 -> :sswitch_c3
        0x2d3ae234 -> :sswitch_b6
        0x302cc35e -> :sswitch_aa
        0x487e843c -> :sswitch_9e
        0x4a573094 -> :sswitch_93
        0x4bbf1cad -> :sswitch_87
        0x4bcda88d -> :sswitch_7b
        0x4f7504e1 -> :sswitch_6f
        0x4f757219 -> :sswitch_63
        0x4f76e594 -> :sswitch_57
        0x6789dfe2 -> :sswitch_4c
        0x76d66fcb -> :sswitch_3f
    .end sparse-switch

    :pswitch_data_624
    .packed-switch 0x0
        :pswitch_4b9
        :pswitch_4b9
        :pswitch_4a0
        :pswitch_4a0
        :pswitch_4a0
        :pswitch_467
        :pswitch_467
        :pswitch_467
        :pswitch_467
        :pswitch_467
        :pswitch_45c
        :pswitch_45c
        :pswitch_45c
        :pswitch_3a3
        :pswitch_3a3
        :pswitch_3a3
        :pswitch_3a3
        :pswitch_3a3
        :pswitch_2db
        :pswitch_2db
        :pswitch_2ba
        :pswitch_2ba
        :pswitch_2ba
        :pswitch_251
        :pswitch_230
        :pswitch_1c1
        :pswitch_1a6
    .end packed-switch

    :sswitch_data_65e
    .sparse-switch
        -0x55d4c8fc -> :sswitch_320
        -0x6cebdd3 -> :sswitch_316
        -0x2a7c002 -> :sswitch_30c
        0x5fb2286 -> :sswitch_300
        0x62f6fe4 -> :sswitch_2f4
    .end sparse-switch

    :pswitch_data_674
    .packed-switch 0x0
        :pswitch_393
        :pswitch_389
        :pswitch_37f
        :pswitch_353
        :pswitch_348
    .end packed-switch

    :sswitch_data_682
    .sparse-switch
        -0x62b40cf1 -> :sswitch_3ce
        -0x607e173f -> :sswitch_3c6
        0x7643c6b5 -> :sswitch_3be
    .end sparse-switch

    :pswitch_data_690
    .packed-switch 0x0
        :pswitch_3de
        :pswitch_3de
        :pswitch_3de
    .end packed-switch
.end method

.method private waitForBind(Lcom/android/server/notification/NotificationShellCmd$ShellNls;)Z
    .registers 5
    .param p1, "nls"    # Lcom/android/server/notification/NotificationShellCmd$ShellNls;

    .line 726
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0x14

    if-ge v0, v1, :cond_1f

    .line 727
    iget-boolean v1, p1, Lcom/android/server/notification/NotificationShellCmd$ShellNls;->isConnected:Z

    if-eqz v1, :cond_12

    .line 728
    const-string v1, "NotifShellCmd"

    const-string v2, "Bound Shell NLS"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    const/4 v1, 0x1

    return v1

    .line 732
    :cond_12
    const-wide/16 v1, 0x64

    :try_start_14
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_17} :catch_18

    .line 735
    goto :goto_1c

    .line 733
    :catch_18
    move-exception v1

    .line 734
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 726
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1f
    nop

    .line 738
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method private waitForSnooze(Lcom/android/server/notification/NotificationShellCmd$ShellNls;Ljava/lang/String;)V
    .registers 9
    .param p1, "nls"    # Lcom/android/server/notification/NotificationShellCmd$ShellNls;
    .param p2, "key"    # Ljava/lang/String;

    .line 709
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0x14

    if-ge v0, v1, :cond_2b

    .line 710
    invoke-virtual {p1}, Landroid/service/notification/NotificationListenerService;->getSnoozedNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    .line 711
    .local v1, "sbns":[Landroid/service/notification/StatusBarNotification;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_1e

    aget-object v4, v1, v3

    .line 712
    .local v4, "sbn":Landroid/service/notification/StatusBarNotification;
    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 713
    return-void

    .line 712
    :cond_1a
    nop

    .line 711
    .end local v4    # "sbn":Landroid/service/notification/StatusBarNotification;
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 717
    :cond_1e
    const-wide/16 v2, 0x64

    :try_start_20
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_23} :catch_24

    .line 720
    goto :goto_28

    .line 718
    :catch_24
    move-exception v2

    .line 719
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 709
    .end local v1    # "sbns":[Landroid/service/notification/StatusBarNotification;
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2b
    nop

    .line 722
    .end local v0    # "i":I
    return-void
.end method

.method private waitForUnbind(Lcom/android/server/notification/NotificationShellCmd$ShellNls;)V
    .registers 5
    .param p1, "nls"    # Lcom/android/server/notification/NotificationShellCmd$ShellNls;

    .line 742
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_1e

    .line 743
    iget-boolean v1, p1, Lcom/android/server/notification/NotificationShellCmd$ShellNls;->isConnected:Z

    if-nez v1, :cond_11

    .line 744
    const-string v1, "NotifShellCmd"

    const-string v2, "Unbound Shell NLS"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    return-void

    .line 748
    :cond_11
    const-wide/16 v1, 0x64

    :try_start_13
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_16} :catch_17

    .line 751
    goto :goto_1b

    .line 749
    :catch_17
    move-exception v1

    .line 750
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 742
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1e
    nop

    .line 754
    .end local v0    # "i":I
    return-void
.end method


# virtual methods
.method protected checkShellCommandPermission(I)Z
    .registers 3
    .param p1, "callingUid"    # I

    .line 128
    if-eqz p1, :cond_6

    const/16 v0, 0x7d0

    if-ne p1, v0, :cond_7

    :cond_6
    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_a

    :goto_9
    const/4 v0, 0x1

    :goto_a
    return v0
.end method

.method ensureChannel(Ljava/lang/String;I)V
    .registers 8
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 442
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Shell command"

    const/4 v2, 0x3

    const-string/jumbo v3, "shell_cmd"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 444
    .local v0, "channel":Landroid/app/NotificationChannel;
    iget-object v1, p0, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    new-instance v2, Landroid/content/pm/ParceledListSlice;

    .line 445
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    .line 444
    invoke-interface {v1, p1, v2}, Landroid/app/INotificationManager;->createNotificationChannels(Ljava/lang/String;Landroid/content/pm/ParceledListSlice;)V

    .line 446
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "created channel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    .line 448
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 447
    invoke-interface {v2, p1, v4, p1, v3}, Landroid/app/INotificationManager;->getNotificationChannel(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 446
    const-string v2, "NotificationService"

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-void
.end method

.method public onCommand(Ljava/lang/String;)I
    .registers 25
    .param p1, "cmd"    # Ljava/lang/String;

    .line 133
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-nez v2, :cond_b

    .line 134
    invoke-virtual/range {p0 .. p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 136
    :cond_b
    const/4 v3, 0x0

    .line 137
    .local v3, "callingPackage":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    .line 138
    .local v4, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 140
    .local v5, "identity":J
    const-string v7, "NotifShellCmd"

    const/4 v8, 0x0

    if-nez v4, :cond_23

    .line 141
    :try_start_19
    const-string/jumbo v0, "root"

    move-object v3, v0

    goto :goto_31

    .line 151
    :catchall_1e
    move-exception v0

    goto/16 :goto_5d4

    .line 148
    :catch_21
    move-exception v0

    goto :goto_36

    .line 143
    :cond_23
    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 144
    .local v0, "packages":[Ljava/lang/String;
    if-eqz v0, :cond_31

    array-length v9, v0

    if-lez v9, :cond_31

    .line 145
    aget-object v9, v0, v8
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_30} :catch_21
    .catchall {:try_start_19 .. :try_end_30} :catchall_1e

    move-object v3, v9

    .line 151
    .end local v0    # "packages":[Ljava/lang/String;
    :cond_31
    :goto_31
    nop

    :goto_32
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 152
    goto :goto_3e

    .line 148
    :goto_36
    nop

    .line 149
    .local v0, "e":Ljava/lang/Exception;
    :try_start_37
    const-string v9, "failed to get caller pkg"

    invoke-static {v7, v9, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_1e

    .line 151
    nop

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_32

    .line 154
    :goto_3e
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v9

    .line 156
    .local v9, "pw":Ljava/io/PrintWriter;
    invoke-virtual {v1, v4}, Lcom/android/server/notification/NotificationShellCmd;->checkShellCommandPermission(I)Z

    move-result v0

    if-nez v0, :cond_7f

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error: permission denied: callingUid="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " callingPackage="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 161
    const/16 v0, 0xff

    return v0

    .line 165
    :cond_7f
    const/16 v0, 0x2d

    const/16 v7, 0x5f

    :try_start_83
    invoke-virtual {v2, v0, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v7

    const/4 v12, 0x3

    const/4 v13, 0x2

    const/4 v15, 0x1

    sparse-switch v7, :sswitch_data_5d8

    :cond_91
    goto/16 :goto_168

    :sswitch_93
    const-string v7, "allow_assistant"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/4 v0, 0x5

    goto/16 :goto_169

    .line 434
    :catch_9e
    move-exception v0

    goto/16 :goto_5b2

    .line 165
    :sswitch_a1
    const-string/jumbo v7, "set_dnd"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    move v0, v8

    goto/16 :goto_169

    :sswitch_ad
    const-string v7, "disallow_listener"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/4 v0, 0x4

    goto/16 :goto_169

    :sswitch_b8
    const-string/jumbo v7, "reset_assistant_user_set"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/4 v0, 0x7

    goto/16 :goto_169

    :sswitch_c4
    const-string v7, "allow_dnd"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    move v0, v15

    goto/16 :goto_169

    :sswitch_cf
    const-string/jumbo v7, "set_bubbles"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0x9

    goto/16 :goto_169

    :sswitch_dc
    const-string/jumbo v7, "post"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0xb

    goto/16 :goto_169

    :sswitch_e9
    const-string/jumbo v7, "list"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0xd

    goto/16 :goto_169

    :sswitch_f6
    const-string v7, "get"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0xe

    goto/16 :goto_169

    :sswitch_102
    const-string/jumbo v7, "unsnooze"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0x10

    goto :goto_169

    :sswitch_10e
    const-string/jumbo v7, "get_approved_assistant"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0x8

    goto :goto_169

    :sswitch_11a
    const-string v7, "disallow_dnd"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    move v0, v13

    goto :goto_169

    :sswitch_124
    const-string v7, "allow_listener"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    move v0, v12

    goto :goto_169

    :sswitch_12e
    const-string/jumbo v7, "snooze"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0x11

    goto :goto_169

    :sswitch_13a
    const-string/jumbo v7, "notify"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0xc

    goto :goto_169

    :sswitch_146
    const-string v7, "disallow_assistant"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/4 v0, 0x6

    goto :goto_169

    :sswitch_150
    const-string/jumbo v7, "set_bubbles_channel"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0xa

    goto :goto_169

    :sswitch_15c
    const-string/jumbo v7, "snoozed"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_163
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_163} :catch_9e

    if-eqz v0, :cond_91

    const/16 v0, 0xf

    goto :goto_169

    :goto_168
    const/4 v0, -0x1

    :goto_169
    const-string v7, "Invalid listener - must be a ComponentName"

    const-string v10, "Invalid assistant - must be a ComponentName"

    packed-switch v0, :pswitch_data_622

    .line 432
    :try_start_170
    invoke-virtual/range {p0 .. p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 376
    :pswitch_175
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0
    :try_end_179
    .catch Ljava/lang/Exception; {:try_start_170 .. :try_end_179} :catch_9e

    .line 377
    .local v0, "subflag":Ljava/lang/String;
    const-string/jumbo v7, "help"

    if-nez v0, :cond_180

    .line 378
    move-object v0, v7

    goto :goto_18d

    .line 379
    :cond_180
    :try_start_180
    const-string v10, "--"

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_18d

    .line 380
    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    move-object v0, v10

    .line 382
    :cond_18d
    :goto_18d
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v10

    .line 383
    .local v10, "flagarg":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v19, v18

    .line 384
    .local v19, "key":Ljava/lang/String;
    move-object/from16 v13, v19

    .end local v19    # "key":Ljava/lang/String;
    .local v13, "key":Ljava/lang/String;
    if-nez v13, :cond_19c

    move-object v0, v7

    .line 385
    :cond_19c
    const/4 v7, 0x0

    .line 386
    .local v7, "criterion":Ljava/lang/String;
    const-wide/16 v19, 0x0

    .line 387
    .local v19, "duration":J
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v21

    sparse-switch v21, :sswitch_data_64a

    :cond_1a6
    goto :goto_1ea

    :sswitch_1a7
    const-string v12, "context"

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    move/from16 v16, v8

    goto :goto_1ec

    :sswitch_1b2
    const-string v12, "criterion"

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    const/16 v16, 0x2

    goto :goto_1ec

    :sswitch_1bd
    const-string/jumbo v14, "until"

    invoke-virtual {v0, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1a6

    move/from16 v16, v12

    goto :goto_1ec

    :sswitch_1c9
    const-string v12, "for"

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    const/16 v16, 0x4

    goto :goto_1ec

    :sswitch_1d4
    const-string v12, "condition"

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    move/from16 v16, v15

    goto :goto_1ec

    :sswitch_1df
    const-string v12, "duration"

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    const/16 v16, 0x5

    goto :goto_1ec

    :goto_1ea
    const/16 v16, -0x1

    :goto_1ec
    packed-switch v16, :pswitch_data_664

    .line 399
    const-string/jumbo v11, "usage: cmd notification snooze (--for <msec> | --context <snooze-criterion-id>) <key>"

    invoke-virtual {v9, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 401
    return v15

    .line 396
    :pswitch_1f6
    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    move-wide/from16 v19, v16

    .line 397
    move-wide/from16 v11, v19

    goto :goto_202

    .line 391
    :pswitch_1ff
    move-object v7, v10

    .line 392
    move-wide/from16 v11, v19

    .line 403
    .end local v19    # "duration":J
    .local v11, "duration":J
    :goto_202
    const-wide/16 v16, 0x0

    cmp-long v18, v11, v16

    if-gtz v18, :cond_20a

    if-eqz v7, :cond_20b

    :cond_20a
    goto :goto_228

    .line 426
    :cond_20b
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error: invalid value for --"

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": "

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 427
    return v15

    .line 404
    :goto_228
    new-instance v8, Lcom/android/server/notification/NotificationShellCmd$ShellNls;

    const/4 v14, 0x0

    invoke-direct {v8, v14}, Lcom/android/server/notification/NotificationShellCmd$ShellNls;-><init>(Lcom/android/server/notification/NotificationShellCmd$ShellNls-IA;)V

    .line 405
    .local v8, "nls":Lcom/android/server/notification/NotificationShellCmd$ShellNls;
    iget-object v14, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v14}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v14

    new-instance v15, Landroid/content/ComponentName;

    .line 406
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v18

    move-object/from16 v22, v0

    .end local v0    # "subflag":Ljava/lang/String;
    .local v22, "subflag":Ljava/lang/String;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 405
    invoke-virtual {v8, v14, v15, v0}, Landroid/service/notification/NotificationListenerService;->registerAsSystemService(Landroid/content/Context;Landroid/content/ComponentName;I)V

    .line 409
    invoke-direct {v1, v8}, Lcom/android/server/notification/NotificationShellCmd;->waitForBind(Lcom/android/server/notification/NotificationShellCmd$ShellNls;)Z

    move-result v0

    if-nez v0, :cond_25f

    .line 410
    const-string v0, "error: could not bind a listener in time"

    invoke-virtual {v9, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 411
    const/4 v0, 0x1

    return v0

    .line 413
    :cond_25f
    cmp-long v0, v11, v16

    if-lez v0, :cond_27f

    .line 414
    const-string/jumbo v0, "snoozing <%s> until time: %s"

    new-instance v2, Ljava/util/Date;

    .line 415
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    add-long/2addr v14, v11

    invoke-direct {v2, v14, v15}, Ljava/util/Date;-><init>(J)V

    filled-new-array {v13, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 414
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 416
    invoke-virtual {v8, v13, v11, v12}, Landroid/service/notification/NotificationListenerService;->snoozeNotification(Ljava/lang/String;J)V

    goto :goto_290

    .line 418
    :cond_27f
    const-string/jumbo v0, "snoozing <%s> until criterion: %s"

    filled-new-array {v13, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    invoke-virtual {v8, v13, v7}, Landroid/service/notification/NotificationListenerService;->snoozeNotification(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    :goto_290
    invoke-direct {v1, v8, v13}, Lcom/android/server/notification/NotificationShellCmd;->waitForSnooze(Lcom/android/server/notification/NotificationShellCmd$ShellNls;Ljava/lang/String;)V

    .line 423
    invoke-virtual {v8}, Landroid/service/notification/NotificationListenerService;->unregisterAsSystemService()V

    .line 424
    invoke-direct {v1, v8}, Lcom/android/server/notification/NotificationShellCmd;->waitForUnbind(Lcom/android/server/notification/NotificationShellCmd$ShellNls;)V

    .line 425
    .end local v8    # "nls":Lcom/android/server/notification/NotificationShellCmd$ShellNls;
    goto/16 :goto_5b1

    .line 360
    .end local v7    # "criterion":Ljava/lang/String;
    .end local v10    # "flagarg":Ljava/lang/String;
    .end local v11    # "duration":J
    .end local v13    # "key":Ljava/lang/String;
    .end local v22    # "subflag":Ljava/lang/String;
    :pswitch_29b
    const/4 v0, 0x0

    .line 361
    .local v0, "mute":Z
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 362
    .local v2, "key":Ljava/lang/String;
    const-string v7, "--mute"

    invoke-virtual {v7, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2ae

    .line 363
    const/4 v0, 0x1

    .line 364
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    move-object v2, v7

    .line 366
    :cond_2ae
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    iget-object v7, v7, Lcom/android/server/notification/NotificationManagerService;->mSnoozeHelper:Lcom/android/server/notification/SnoozeHelper;

    invoke-virtual {v7, v2}, Lcom/android/server/notification/SnoozeHelper;->getNotification(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v7

    if-eqz v7, :cond_2d5

    .line 367
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "unsnoozing: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 368
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    const/4 v8, 0x0

    invoke-virtual {v7, v2, v8, v0}, Lcom/android/server/notification/NotificationManagerService;->unsnoozeNotificationInt(Ljava/lang/String;Lcom/android/server/notification/ManagedServices$ManagedServiceInfo;Z)V

    goto/16 :goto_5b1

    .line 370
    :cond_2d5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error: no snoozed otification matching key: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 371
    const/4 v7, 0x1

    return v7

    .line 345
    .end local v0    # "mute":Z
    .end local v2    # "key":Ljava/lang/String;
    :pswitch_2eb
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 346
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v2, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    iget-object v2, v2, Lcom/android/server/notification/NotificationManagerService;->mSnoozeHelper:Lcom/android/server/notification/SnoozeHelper;

    .line 347
    .local v2, "sh":Lcom/android/server/notification/SnoozeHelper;
    invoke-virtual {v2}, Lcom/android/server/notification/SnoozeHelper;->getSnoozed()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2fc
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_344

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/notification/NotificationRecord;

    .line 348
    .local v8, "nr":Lcom/android/server/notification/NotificationRecord;
    invoke-virtual {v8}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v10

    invoke-virtual {v10}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 349
    .local v10, "pkg":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v11

    .line 350
    .local v11, "key":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " snoozed, time="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    invoke-virtual {v8}, Lcom/android/server/notification/NotificationRecord;->getUserId()I

    move-result v13

    .line 351
    invoke-virtual {v2, v13, v10, v11}, Lcom/android/server/notification/SnoozeHelper;->getSnoozeTimeForUnpostedNotification(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " context="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-virtual {v8}, Lcom/android/server/notification/NotificationRecord;->getUserId()I

    move-result v13

    .line 354
    invoke-virtual {v2, v13, v10, v11}, Lcom/android/server/notification/SnoozeHelper;->getSnoozeContextForUnpostedNotification(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 350
    invoke-virtual {v9, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 356
    .end local v8    # "nr":Lcom/android/server/notification/NotificationRecord;
    .end local v10    # "pkg":Ljava/lang/String;
    .end local v11    # "key":Ljava/lang/String;
    goto :goto_2fc

    .line 357
    :cond_344
    goto/16 :goto_5b1

    .line 334
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local v2    # "sh":Lcom/android/server/notification/SnoozeHelper;
    :pswitch_346
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 335
    .local v0, "key":Ljava/lang/String;
    iget-object v2, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v2, v0}, Lcom/android/server/notification/NotificationManagerService;->getNotificationRecord(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v2

    .line 336
    .local v2, "nr":Lcom/android/server/notification/NotificationRecord;
    if-eqz v2, :cond_360

    .line 337
    const-string v7, ""

    iget-object v8, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v8}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v8

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v7, v8, v10}, Lcom/android/server/notification/NotificationRecord;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/content/Context;Z)V

    goto/16 :goto_5b1

    .line 339
    :cond_360
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error: no active notification matching key: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 340
    const/4 v7, 0x1

    return v7

    .line 329
    .end local v0    # "key":Ljava/lang/String;
    .end local v2    # "nr":Lcom/android/server/notification/NotificationRecord;
    :pswitch_376
    iget-object v0, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    iget-object v0, v0, Lcom/android/server/notification/NotificationManagerService;->mNotificationsByKey:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_382
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_392

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 330
    .local v2, "key":Ljava/lang/String;
    invoke-virtual {v9, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 331
    .end local v2    # "key":Ljava/lang/String;
    goto :goto_382

    .line 332
    :cond_392
    goto/16 :goto_5b1

    .line 326
    :pswitch_394
    invoke-direct {v1, v9, v3, v4}, Lcom/android/server/notification/NotificationShellCmd;->doNotify(Ljava/io/PrintWriter;Ljava/lang/String;I)I

    .line 327
    goto/16 :goto_5b1

    .line 309
    :pswitch_399
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 310
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 311
    .local v2, "channelId":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    .line 312
    .local v7, "allow":Z
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v8

    .line 313
    .local v8, "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_3bc

    .line 314
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    move v8, v10

    .line 316
    :cond_3bc
    iget-object v10, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    invoke-interface {v10, v3, v8, v0, v2}, Landroid/app/INotificationManager;->getNotificationChannel(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v10

    .line 318
    .local v10, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v10, v7}, Landroid/app/NotificationChannel;->setAllowBubbles(Z)V

    .line 319
    iget-object v11, v1, Lcom/android/server/notification/NotificationShellCmd;->mPm:Landroid/content/pm/PackageManager;

    const/4 v12, 0x0

    invoke-virtual {v11, v0, v12}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v11

    invoke-static {v8, v11}, Landroid/os/UserHandle;->getUid(II)I

    move-result v11

    .line 320
    .local v11, "appUid":I
    iget-object v12, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    invoke-interface {v12, v0, v11, v10}, Landroid/app/INotificationManager;->updateNotificationChannelForPackage(Ljava/lang/String;ILandroid/app/NotificationChannel;)V

    .line 322
    goto/16 :goto_5b1

    .line 292
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v2    # "channelId":Ljava/lang/String;
    .end local v7    # "allow":Z
    .end local v8    # "userId":I
    .end local v10    # "channel":Landroid/app/NotificationChannel;
    .end local v11    # "appUid":I
    :pswitch_3d7
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 293
    .restart local v0    # "packageName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 294
    .local v2, "preference":I
    if-gt v2, v12, :cond_3e7

    if-gez v2, :cond_3e8

    :cond_3e7
    goto :goto_40d

    .line 299
    :cond_3e8
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v7

    .line 300
    .local v7, "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3fb

    .line 301
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    move v7, v8

    .line 303
    :cond_3fb
    iget-object v8, v1, Lcom/android/server/notification/NotificationShellCmd;->mPm:Landroid/content/pm/PackageManager;

    const/4 v10, 0x0

    invoke-virtual {v8, v0, v10}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v7, v8}, Landroid/os/UserHandle;->getUid(II)I

    move-result v8

    .line 304
    .local v8, "appUid":I
    iget-object v10, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    invoke-interface {v10, v0, v8, v2}, Landroid/app/INotificationManager;->setBubblesAllowed(Ljava/lang/String;II)V

    .line 305
    goto/16 :goto_5b1

    .line 295
    .end local v7    # "userId":I
    .end local v8    # "appUid":I
    :goto_40d
    const-string v7, "Invalid preference - must be between 0-3 (0=none 1=all 2=selected)"

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 297
    const/4 v7, -0x1

    return v7

    .line 278
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v2    # "preference":I
    :pswitch_414
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 279
    .local v0, "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_427

    .line 280
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move v0, v2

    .line 282
    :cond_427
    iget-object v2, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v2, v0}, Lcom/android/server/notification/NotificationManagerService;->getApprovedAssistant(I)Landroid/content/ComponentName;

    move-result-object v2

    .line 283
    .local v2, "approvedAssistant":Landroid/content/ComponentName;
    if-nez v2, :cond_437

    .line 284
    const-string/jumbo v7, "null"

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_5b1

    .line 286
    :cond_437
    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 288
    goto/16 :goto_5b1

    .line 270
    .end local v0    # "userId":I
    .end local v2    # "approvedAssistant":Landroid/content/ComponentName;
    :pswitch_440
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 271
    .restart local v0    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_453

    .line 272
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move v0, v2

    .line 274
    :cond_453
    iget-object v2, v1, Lcom/android/server/notification/NotificationShellCmd;->mDirectService:Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v2, v0}, Lcom/android/server/notification/NotificationManagerService;->resetAssistantUserSet(I)V

    .line 275
    goto/16 :goto_5b1

    .line 257
    .end local v0    # "userId":I
    :pswitch_45a
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 258
    .local v0, "cn":Landroid/content/ComponentName;
    if-nez v0, :cond_469

    .line 259
    invoke-virtual {v9, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 260
    const/4 v2, -0x1

    return v2

    .line 262
    :cond_469
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 263
    .local v2, "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_47c

    .line 264
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 266
    :cond_47c
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x0

    invoke-interface {v7, v0, v2, v8}, Landroid/app/INotificationManager;->setNotificationAssistantAccessGrantedForUser(Landroid/content/ComponentName;IZ)V

    .line 268
    .end local v0    # "cn":Landroid/content/ComponentName;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 244
    :pswitch_484
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 245
    .restart local v0    # "cn":Landroid/content/ComponentName;
    if-nez v0, :cond_493

    .line 246
    invoke-virtual {v9, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 247
    const/4 v2, -0x1

    return v2

    .line 249
    :cond_493
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 250
    .restart local v2    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4a6

    .line 251
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 253
    :cond_4a6
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x1

    invoke-interface {v7, v0, v2, v8}, Landroid/app/INotificationManager;->setNotificationAssistantAccessGrantedForUser(Landroid/content/ComponentName;IZ)V

    .line 255
    .end local v0    # "cn":Landroid/content/ComponentName;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 230
    :pswitch_4ae
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 231
    .restart local v0    # "cn":Landroid/content/ComponentName;
    if-nez v0, :cond_4bd

    .line 232
    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 233
    const/4 v2, -0x1

    return v2

    .line 235
    :cond_4bd
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 236
    .restart local v2    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4d0

    .line 237
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 239
    :cond_4d0
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x0

    const/4 v10, 0x1

    invoke-interface {v7, v0, v2, v8, v10}, Landroid/app/INotificationManager;->setNotificationListenerAccessGrantedForUser(Landroid/content/ComponentName;IZZ)V

    .line 242
    .end local v0    # "cn":Landroid/content/ComponentName;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 216
    :pswitch_4d9
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 217
    .restart local v0    # "cn":Landroid/content/ComponentName;
    if-nez v0, :cond_4e8

    .line 218
    invoke-virtual {v9, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 219
    const/4 v2, -0x1

    return v2

    .line 221
    :cond_4e8
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 222
    .restart local v2    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4fb

    .line 223
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 225
    :cond_4fb
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x1

    invoke-interface {v7, v0, v2, v8, v8}, Landroid/app/INotificationManager;->setNotificationListenerAccessGrantedForUser(Landroid/content/ComponentName;IZZ)V

    .line 228
    .end local v0    # "cn":Landroid/content/ComponentName;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 206
    :pswitch_503
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 207
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 208
    .restart local v2    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_51a

    .line 209
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 211
    :cond_51a
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x0

    invoke-interface {v7, v0, v2, v8}, Landroid/app/INotificationManager;->setNotificationPolicyAccessGrantedForUser(Ljava/lang/String;IZ)V

    .line 214
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 195
    :pswitch_522
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 196
    .restart local v0    # "packageName":Ljava/lang/String;
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 197
    .restart local v2    # "userId":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_539

    .line 198
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move v2, v7

    .line 200
    :cond_539
    iget-object v7, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v8, 0x1

    invoke-interface {v7, v0, v2, v8}, Landroid/app/INotificationManager;->setNotificationPolicyAccessGrantedForUser(Ljava/lang/String;IZ)V

    .line 203
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v2    # "userId":I
    goto/16 :goto_5b1

    .line 167
    :pswitch_541
    const/4 v2, -0x1

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 168
    .local v0, "mode":Ljava/lang/String;
    const/4 v7, 0x0

    .line 169
    .local v7, "interruptionFilter":I
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_674

    :cond_54e
    goto :goto_58f

    :sswitch_54f
    const-string/jumbo v8, "none"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    const/4 v10, 0x0

    goto :goto_590

    :sswitch_55a
    const-string/jumbo v8, "off"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    const/4 v10, 0x5

    goto :goto_590

    :sswitch_565
    const-string v8, "all"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    const/4 v10, 0x4

    goto :goto_590

    :sswitch_56f
    const-string/jumbo v8, "on"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    const/4 v10, 0x1

    goto :goto_590

    :sswitch_57a
    const-string/jumbo v8, "priority"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    const/4 v10, 0x2

    goto :goto_590

    :sswitch_585
    const-string v8, "alarms"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54e

    move v10, v12

    goto :goto_590

    :goto_58f
    move v10, v2

    :goto_590
    packed-switch v10, :pswitch_data_68e

    goto :goto_59c

    .line 182
    :pswitch_594
    const/4 v7, 0x1

    goto :goto_59c

    .line 178
    :pswitch_596
    const/4 v7, 0x4

    .line 179
    goto :goto_59c

    .line 175
    :pswitch_598
    const/4 v7, 0x2

    .line 176
    goto :goto_59c

    .line 172
    :pswitch_59a
    const/4 v7, 0x3

    .line 173
    nop

    .line 184
    :goto_59c
    move v2, v7

    .line 185
    .local v2, "filter":I
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v8

    if-eqz v8, :cond_5aa

    .line 186
    iget-object v8, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v10, 0x1

    invoke-interface {v8, v3, v2, v10}, Landroid/app/INotificationManager;->setInterruptionFilter(Ljava/lang/String;IZ)V

    goto :goto_5b0

    .line 189
    :cond_5aa
    iget-object v8, v1, Lcom/android/server/notification/NotificationShellCmd;->mBinderService:Landroid/app/INotificationManager;

    const/4 v10, 0x0

    invoke-interface {v8, v3, v2, v10}, Landroid/app/INotificationManager;->setInterruptionFilter(Ljava/lang/String;IZ)V
    :try_end_5b0
    .catch Ljava/lang/Exception; {:try_start_180 .. :try_end_5b0} :catch_9e

    .line 193
    .end local v0    # "mode":Ljava/lang/String;
    .end local v2    # "filter":I
    .end local v7    # "interruptionFilter":I
    :goto_5b0
    nop

    .line 437
    :goto_5b1
    goto :goto_5d2

    .line 434
    :goto_5b2
    nop

    .line 435
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error occurred. Check logcat for details. "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 436
    const-string v2, "NotificationService"

    const-string v7, "Error running shell command"

    invoke-static {v2, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 438
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_5d2
    const/4 v2, 0x0

    return v2

    .line 151
    .end local v9    # "pw":Ljava/io/PrintWriter;
    :goto_5d4
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 152
    throw v0

    :sswitch_data_5d8
    .sparse-switch
        -0x7a8dd0c2 -> :sswitch_15c
        -0x677a47b2 -> :sswitch_150
        -0x4f05a8e6 -> :sswitch_146
        -0x3df868b7 -> :sswitch_13a
        -0x3580721a -> :sswitch_12e
        -0x19cf0b16 -> :sswitch_124
        -0x199eb9aa -> :sswitch_11a
        -0x18b58921 -> :sswitch_10e
        -0xa97a41 -> :sswitch_102
        0x18f56 -> :sswitch_f6
        0x32b09e -> :sswitch_e9
        0x3498a0 -> :sswitch_dc
        0xca4be8a -> :sswitch_cf
        0x16318b24 -> :sswitch_c4
        0x28bd431f -> :sswitch_b8
        0x4af068f8 -> :sswitch_ad
        0x76556fbd -> :sswitch_a1
        0x7dcb4968 -> :sswitch_93
    .end sparse-switch

    :pswitch_data_622
    .packed-switch 0x0
        :pswitch_541
        :pswitch_522
        :pswitch_503
        :pswitch_4d9
        :pswitch_4ae
        :pswitch_484
        :pswitch_45a
        :pswitch_440
        :pswitch_414
        :pswitch_3d7
        :pswitch_399
        :pswitch_394
        :pswitch_394
        :pswitch_376
        :pswitch_346
        :pswitch_2eb
        :pswitch_29b
        :pswitch_175
    .end packed-switch

    :sswitch_data_64a
    .sparse-switch
        -0x76bbb26c -> :sswitch_1df
        -0x335692e5 -> :sswitch_1d4
        0x18cc9 -> :sswitch_1c9
        0x6a47f5e -> :sswitch_1bd
        0x16e20ea1 -> :sswitch_1b2
        0x38b735af -> :sswitch_1a7
    .end sparse-switch

    :pswitch_data_664
    .packed-switch 0x0
        :pswitch_1ff
        :pswitch_1ff
        :pswitch_1ff
        :pswitch_1f6
        :pswitch_1f6
        :pswitch_1f6
    .end packed-switch

    :sswitch_data_674
    .sparse-switch
        -0x545a2fbe -> :sswitch_585
        -0x4577865c -> :sswitch_57a
        0xddf -> :sswitch_56f
        0x179a1 -> :sswitch_565
        0x1ad6f -> :sswitch_55a
        0x33af38 -> :sswitch_54f
    .end sparse-switch

    :pswitch_data_68e
    .packed-switch 0x0
        :pswitch_59a
        :pswitch_59a
        :pswitch_598
        :pswitch_596
        :pswitch_594
        :pswitch_594
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 758
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string/jumbo v1, "usage: cmd notification SUBCMD [args]\n\nSUBCMDs:\n  allow_listener COMPONENT [user_id (current user if not specified)]\n  disallow_listener COMPONENT [user_id (current user if not specified)]\n  allow_assistant COMPONENT [user_id (current user if not specified)]\n  remove_assistant COMPONENT [user_id (current user if not specified)]\n  set_dnd [on|none (same as on)|priority|alarms|all|off (same as all)]\n  allow_dnd PACKAGE [user_id (current user if not specified)]\n  disallow_dnd PACKAGE [user_id (current user if not specified)]\n  reset_assistant_user_set [user_id (current user if not specified)]\n  get_approved_assistant [user_id (current user if not specified)]\n  post [--help | flags] TAG TEXT\n  set_bubbles PACKAGE PREFERENCE (0=none 1=all 2=selected) [user_id (current user if not specified)]\n  set_bubbles_channel PACKAGE CHANNEL_ID ALLOW [user_id (current user if not specified)]\n  list\n  get <notification-key>\n  snooze --for <msec> <notification-key>\n  unsnooze <notification-key>\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 759
    return-void
.end method

.method parseIcon(Landroid/content/res/Resources;Ljava/lang/String;)Landroid/graphics/drawable/Icon;
    .registers 7
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "encoded"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 452
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 453
    :cond_8
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file://"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 456
    :cond_21
    const-string/jumbo v0, "http:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_8d

    .line 457
    const-string/jumbo v0, "https:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_8d

    .line 458
    const-string v0, "content:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_8d

    .line 459
    const-string v0, "file:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_8d

    .line 460
    const-string v0, "android.resource:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_8d

    .line 463
    :cond_50
    const-string v0, "@"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_6e

    .line 464
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "drawable"

    const-string v3, "android"

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 466
    .local v0, "resid":I
    if-eqz v0, :cond_6c

    .line 467
    invoke-static {p1, v0}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    return-object v1

    .line 466
    :cond_6c
    nop

    .line 469
    .end local v0    # "resid":I
    :cond_6d
    goto :goto_8c

    :cond_6e
    const-string v0, "data:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 470
    const/16 v0, 0x2c

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 471
    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 472
    .local v1, "bits":[B
    array-length v2, v1

    invoke-static {v1, v0, v2}, Landroid/graphics/drawable/Icon;->createWithData([BII)Landroid/graphics/drawable/Icon;

    move-result-object v0

    return-object v0

    .line 474
    .end local v1    # "bits":[B
    :goto_8c
    return-object v1

    .line 461
    :cond_8d
    :goto_8d
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 462
    .local v0, "asUri":Landroid/net/Uri;
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithContentUri(Landroid/net/Uri;)Landroid/graphics/drawable/Icon;

    move-result-object v1

    return-object v1
.end method
