.class public interface abstract Lcom/motorola/android/provider/Checkin$Stats;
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
    name = "Stats"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/android/provider/Checkin$Stats$Tag;
    }
.end annotation


# static fields
.field public static final blacklist CONTENT_URI:Landroid/net/Uri;

.field public static final blacklist COUNT:Ljava/lang/String; = "count"

.field public static final blacklist SUM:Ljava/lang/String; = "sum"

.field public static final blacklist TABLE_NAME:Ljava/lang/String; = "stats"

.field public static final blacklist TAG:Ljava/lang/String; = "tag"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 148
    nop

    .line 149
    const-string v0, "content://com.motorola.android.server.checkin/stats"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/Checkin$Stats;->CONTENT_URI:Landroid/net/Uri;

    .line 148
    return-void
.end method
