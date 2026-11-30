.class public interface abstract Lcom/motorola/android/provider/Checkin$Crashes;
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
    name = "Crashes"
.end annotation


# static fields
.field public static final blacklist CONTENT_URI:Landroid/net/Uri;

.field public static final blacklist DATA:Ljava/lang/String; = "data"

.field public static final blacklist LOGS:Ljava/lang/String; = "logs"

.field public static final blacklist TABLE_NAME:Ljava/lang/String; = "crashes"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 224
    nop

    .line 225
    const-string v0, "content://com.motorola.android.server.checkin/crashes"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/Checkin$Crashes;->CONTENT_URI:Landroid/net/Uri;

    .line 224
    return-void
.end method
