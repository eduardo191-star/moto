.class public abstract Lcom/android/wifi/x/android/util/BackupUtils;
.super Ljava/lang/Object;
.source "BackupUtils.java"


# direct methods
.method public static readString(Ljava/io/DataInputStream;)Ljava/lang/String;
    .registers 3

    .line 48
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static writeString(Ljava/io/DataOutputStream;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_a

    const/4 v0, 0x1

    .line 53
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 54
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 p1, 0x0

    .line 56
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    return-void
.end method
