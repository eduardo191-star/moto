.class public interface abstract Lcom/motorola/android/provider/Checkin$Events;
.super Ljava/lang/Object;
.source "Checkin.java"

# interfaces
.implements Landroid/provider/BaseColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/Checkin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Events"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/android/provider/Checkin$Events$Tag;
    }
.end annotation


# static fields
.field public static final blacklist CONTENT_URI:Landroid/net/Uri;

.field public static final blacklist DATE:Ljava/lang/String; = "date"

.field public static final blacklist NAME:Ljava/lang/String; = "name"

.field public static final blacklist PRIV_BITFIELD:Ljava/lang/String; = "privacy"

.field public static final blacklist QUERY_EVENT_TAGS:Ljava/lang/String; = "eventTags"

.field public static final blacklist QUERY_KERNEL_EVENT_TAGS:Ljava/lang/String; = "kernelEventTags"

.field public static final blacklist QUERY_KEY:Ljava/lang/String; = "tagType"

.field public static final blacklist QUERY_PROCESS_TAGS:Ljava/lang/String; = "processTags"

.field public static final blacklist TABLE_NAME:Ljava/lang/String; = "events"

.field public static final blacklist TAG:Ljava/lang/String; = "tag"

.field public static final blacklist VALUE:Ljava/lang/String; = "value"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 74
    nop

    .line 75
    const-string v0, "content://com.motorola.android.server.checkin/events"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/Checkin$Events;->CONTENT_URI:Landroid/net/Uri;

    .line 74
    return-void
.end method
