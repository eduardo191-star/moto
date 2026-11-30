.class public final Landroid/system/StructDlInfo;
.super Ljava/lang/Object;
.source "StructDlInfo.java"


# annotations
.annotation build Landroid/annotation/FlaggedApi;
    value = "com.android.libcore.openjdk_21_v2_apis"
.end annotation


# instance fields
.field public final whitelist test-api dli_fbase:J

.field public final whitelist test-api dli_fname:Ljava/lang/String;

.field public final whitelist test-api dli_saddr:J

.field public final whitelist test-api dli_sname:Ljava/lang/String;


# direct methods
.method public constructor whitelist test-api <init>(Ljava/lang/String;JLjava/lang/String;J)V
    .registers 7
    .param p1, "dli_fname"    # Ljava/lang/String;
    .param p2, "dli_fbase"    # J
    .param p4, "dli_sname"    # Ljava/lang/String;
    .param p5, "dli_saddr"    # J

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Landroid/system/StructDlInfo;->dli_fname:Ljava/lang/String;

    .line 37
    iput-wide p2, p0, Landroid/system/StructDlInfo;->dli_fbase:J

    .line 38
    iput-object p4, p0, Landroid/system/StructDlInfo;->dli_sname:Ljava/lang/String;

    .line 39
    iput-wide p5, p0, Landroid/system/StructDlInfo;->dli_saddr:J

    .line 40
    return-void
.end method


# virtual methods
.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 44
    invoke-static {p0}, Llibcore/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
