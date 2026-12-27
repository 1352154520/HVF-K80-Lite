.class final Lio/github/usama6878786/hypervolumefine/CurveGuard;
.super Ljava/lang/Object;

.field private static volatile cached:I = -0x1

.field public static volatile logical:I

.method public static steps(I)I
    .locals 5
    if-lez p0, :original
    const-string v0, "dali"
    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    invoke-virtual {v0,v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :original
    sget v0, Lio/github/usama6878786/hypervolumefine/CurveGuard;->cached:I
    if-gez v0, :done
    const/4 v0, 0
    :open
    new-instance v1, Ljava/io/RandomAccessFile;
    const-string v2, "/system_ext/lib64/libaudiopolicycustomextensions.so"
    const-string v3, "r"
    invoke-direct {v1,v2,v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :read
    const v2, 267216
    invoke-static {v1,v2}, Lio/github/usama6878786/hypervolumefine/CurveGuard;->word(Ljava/io/RandomAccessFile;I)I
    move-result v2
    const v3, 0x51003ae8
    if-ne v2,v3,:close
    const v2, 267228
    invoke-static {v1,v2}, Lio/github/usama6878786/hypervolumefine/CurveGuard;->word(Ljava/io/RandomAccessFile;I)I
    move-result v3
    const v2, 267340
    invoke-static {v1,v2}, Lio/github/usama6878786/hypervolumefine/CurveGuard;->word(Ljava/io/RandomAccessFile;I)I
    move-result v2
    if-ne v2,v3,:close
    const v4, 0x52800009
    xor-int/2addr v2,v4
    and-int/lit8 v3,v2,31
    if-nez v3,:close
    ushr-int/lit8 v2,v2,5
    const/16 v3,20
    if-lt v2,v3,:close
    const/16 v3,150
    if-gt v2,v3,:close
    move v0,v2
    :endread
    goto :close
    .catch Ljava/lang/Exception; {:open .. :read} :fail
    .catch Ljava/lang/Exception; {:read .. :endread} :error
    :error
    move-exception v2
    :close
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :endclose
    goto :save
    .catch Ljava/lang/Exception; {:close .. :endclose} :fail
    :fail
    move-exception v2
    :save
    sput v0, Lio/github/usama6878786/hypervolumefine/CurveGuard;->cached:I
    :done
    if-nez v0,:ret
    const-string v1, "OS4.0.4.0.XONCNXM"
    sget-object v2,Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;
    invoke-virtual {v1,v2},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1,:ret
    sget v0,Lio/github/usama6878786/hypervolumefine/CurveGuard;->logical:I
    if-nez v0,:ret
    const/16 v1,30
    if-eq p0,v1,:original
    sput p0,Lio/github/usama6878786/hypervolumefine/CurveGuard;->logical:I
    return p0
    :ret
    return v0
    :original
    return p0
.end method

.method private static word(Ljava/io/RandomAccessFile;I)I
    .locals 2
    int-to-long v0,p1
    invoke-virtual {p0,v0,v1}, Ljava/io/RandomAccessFile;->seek(J)V
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->readInt()I
    move-result v0
    invoke-static {v0}, Ljava/lang/Integer;->reverseBytes(I)I
    move-result v0
    return v0
.end method
