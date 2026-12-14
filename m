Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260994;
	b=5L/lqG+x+dhmBEn7JoYffgHuPF3BWSuJ1zH76Om0FUzqXQ4VVjFUeTxQmnRUKgNPSgLE
	 /8dIhrFxF2ZdB1n8vSTkgWDq7AV0hvy6dbKAWKPFD4OBf0TUW/YF8PrsAs5tBz+s93+Q+
	 p/+BtcTErSvuSxfunKEZMZeduHXrVeM/D5CVirwQwiZad4YYNEQPKOJvCvLxgvs1IoJvf
	 54MSKIAZccV0ZmN+yPpJm6u88vWWK2cU+a4nXVqIKSRtSQ0pkxK4Uu43C8RNHnzFe1JYq
	 qxQb2onXKNK6reV19em2KxntPVQgvdqwsXGqEsq+gaUb7kEIZPw/XYhRtkDlebDsVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260994;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6adNAiz0A5wY0L6qJ/88263aJZQWv46TUVyYuFxz+ts=;
	b=kAvzDKd/Af8cs+rRO7vAXtxozSivttfchmae5BTAeuVnqMk+cIRcuQvkeOCFWjkLuS8u
	 5MrVSLhGxeLsLbqdC58Udnt3Pilp0q8YWAyrmZIIwRvEIskyH/z6jQqPvhCrpXuWqfnql
	 2LfNEjX61pYaMVRTsxc7POjAVzdCmmg2uqakdO5Un517pAMiI3XBDsjzAhaDnJ5eKMkyU
	 rmOyrg4Jis5TTDACpgPeMfpiyeyFffcfM/CILr/S4OxGewDBfkU7mGay4OQaTIpYDR1lf
	 L4oaIFEWllQmAvmsvPIPO8T831WoYxZgMIWwA/JYjhvp7yJKzuzwZJGyrGTKvZhMFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kCA0P+7Z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WeMBsUqR;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78285606A6AC
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78285606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kCA0P+7Z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WeMBsUqR
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id AE5AE13802D8
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:09:52 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:09:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260992;
	 x=1797264592; bh=6adNAiz0A5wY0L6qJ/88263aJZQWv46TUVyYuFxz+ts=; b=
	kCA0P+7ZSj1EOJLHJt3BchzU2Q9ASsjyQdiJ6v02iwNh5koLXj+Q/W2OvSDfh5w8
	/BzJAeWUvp/Eq/VKs5q9yZWdqaEcpvXAaUvm7LW8EDUrsc089bEQF+QBfxQsa8St
	wTNiXckQO69HJBBhMd3Qq6ZKZS7OUzv4E8n3NW1jTPW56+2BZGzEjxXxLPZsaKv0
	SV8XBoV00F6k7VADQtNlnFf7lRSJ97vAo+gl3kJuTdQUbT+bRFdkifOmcW3h7aNV
	5X5D5TZKBXfmBL0f41F/hFFYLaYuSLaAG4D6gHPlJB8+hIyYWbwmywtwpkoHzYjh
	FvxXrGz9kO0iUGqzaTSVCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260992; x=
	1797264592; bh=6adNAiz0A5wY0L6qJ/88263aJZQWv46TUVyYuFxz+ts=; b=W
	eMBsUqR2yhhstavIms6hgAbIwhxa0FHTomXzRtdXapZGFzkTaA1p+NZZfTW4IMMX
	ZCwqHpXXrq7gs9AzGXbnHRrPNFyKiNq5YmGwTn/zjHaM0Pfes60MXZ2jJuZwTEQb
	1IyuqVdBKfdZC1gQRbNABPzrrK8rRuPEN9nHJ40q7KJP2vGGLLO4VeqY98HFWYI/
	RVmxOsJXS2mVUi5qsw03kuLd7CVQ5EYvQ0uBcM+mIEkWZWB3aoFxvjlaNRUV39nn
	6X0u71NEEbYBoqRCoAsPb1O8KaqKKIJqwQMm+dzxWL8mWAh+RIk8syAd/iFZGm56
	LygFHSF5Y/CxP7e70DoBQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260992; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NkxKexaxLzFzRGiXNfMTIW+/CAqo4WKTTfdS5v5iZXwDDSY
	qB8n4GhZc+FgS7LOqDKEnctySFq6GBRPIBZomfdQEwXO1cdH0qLc21+M3FZrFt+U
	Fx/GOUc8TJFTRRS6BaT3YqS4XjoLoXq1Lw33POOS4lvahemlr6voF7YV7URzRhnB
	ATKvR2nYsBLClQwru4j/fJNvUe4fb9SR7gd0X/2+0Oo9+vn94C/VrMgxM3U3QpVg
	CsGG/swJnyMTT4T9/6t82X6byniDOL5G02Ofn+l8Lfv63B2nbTPt16v1BdmJUn7D
	qVvGUmIADiegr/tZygdT7ydH+hqckYNqzW7JDsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wHMRgrb2WKrm3vdKCXN1Yh1IPbrx705fVxZgN9UfWIw=:SUBJ7JJkstr4zGvEPnXQWTmJecbVPLacQNeudA0PjO4=;
X-ME-Sender: <xms:wAYga3F4WAZ81JLWty84G0cbpWRncXOd5BQ8xgwM6cSbYBSlAw3yhA>
    <xme:wAYga_KhmxGhUJzu84jtbYnh3mbjhMD9RFuTEk4LFeHx6dlO2nmDJg62uxuDZDmwp
    aHeDPIGdaOqoKSPrfavb80dVXZCYzLO3damr5IfRU3Ds-rr7X3Ij2Kq>
X-ME-Proxy-Cause: dmFkZTF82jskwN5YcODdbd5sIihmbTwigX3v5BK1JMSnDd9z1AZA6WIGVoiWqIGOBl2l2T
    hLS4N7xMzEZPfP1Su/areVYnvhgR6x3BNHjfrJDywvnXhbPlVJ7j0mHr3h/wJRTxKyL1yw
    f2P7TTVWqkO35y3Yark9WyKw2k3BnJkeLm5/094xhFYCYDHck5wog3O/SE53Hm8WzVQWhy
    DVU859/TZJijE5reWil+/c4mRyYTL8vY2sYPCzswrkgcayKoT02d45QX6BuqqetVPahx93
    WY1ukY6zYcsLSu8rw8mfZRAIfx8GDjcBWReUuQS9hoOXHwJcssRrw/It584UcogzF8qKGI
    3qprfUzKXQCKMa95OEMST6HM9ft/7lKZOd/V1qZwHHfejOssMjp7vrlLF9OFy2C769Q5oZ
    6KGqqZNJ7E+lWT/Lsc9plasomhFfFfRS883YO2pMRzk3BLgGIYGCRKpKmm4qb9hDxgXxWg
    0W+wKdqJHI6gHEbVKrZbjBrtHqZF21jOs5gdCBlcPdDOGBAuYDrNveerGNBRCk+DwpacAv
    fiP1OTmK/6HaBt5n0pONc5nokzVFLXpcurG0sZGc17HbXATERW8hqbvn6ZRZi7I3tVat7n
    GSZfH0SDzt9sQ6tvbHJKWIwwYtMxx/Dyd55rS0amdLe1VLtSkeJnJV5IhFQQ
X-ME-Proxy: <xmx:wAYga6HEkwIBN9ZsWM40UqKev-_l26znOk4SQhXxn0W_b8LgT4qmgQ>
    <xmx:wAYgawNSUMDYzZlpENoAbWwYCkJiZToiXkqNUe-HIR09lcVdG-xbWw>
    <xmx:wAYgaxuu0ZheYzAm6urMqumE8GejBEOYzRlt8KYHAntOWqQAAUOIpA>
    <xmx:wAYga2IzOmtWg2sMPQwNOhaYP8_ZjBC0tzYC8mdeNZb6Gy1Ol6XjPA>
    <xmx:wAYga04AzWHD8Sc4md8mKmi8kwIcnr_Bz8rSXJFcv5hTyGifEsyRbvbY>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 451B8B6006E; Mon, 14 Dec 2026 10:09:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALwhaNyRGprN
Date: Mon, 14 Dec 2026 10:09:31 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>,
 "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Christoph Hellwig" <hch@infradead.org>,
 "Matthew Wilcox" <willy@infradead.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Shuah Khan" <shuah@kernel.org>, bpf@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-bpf-file-readahead-v2-2-4a0e6325a0fb@bacik.io>
In-Reply-To: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
References: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: test bpf_file_readahead()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Add tests for bpf_file_readahead().  One drops a file from the page cache,
and has a program that only reads the page cache call bpf_file_readahead()
until it can read all of the file.  It's skipped if the file system can't
drop the file or read it ahead, like tmpfs or overlayfs.

The others check that bad arguments are refused, and programs that can't
sleep.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 .../selftests/bpf/prog_tests/file_reader.c    | 175 ++++++++++++++++++
 .../testing/selftests/bpf/progs/file_reader.c |  63 +++++++
 .../selftests/bpf/progs/file_reader_fail.c    |  39 ++++
 3 files changed, 277 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/file_reader.c b/tools/testing/selftests/bpf/prog_tests/file_reader.c
index e59c6c87e9d56..9a8e2a95e70da 100644
--- a/tools/testing/selftests/bpf/prog_tests/file_reader.c
+++ b/tools/testing/selftests/bpf/prog_tests/file_reader.c
@@ -8,6 +8,8 @@
 #include <dlfcn.h>
 #include <sys/mman.h>
 #include <sys/stat.h>
+#include <sys/vfs.h>
+#include <linux/magic.h>
 
 const char *user_ptr = "hello world";
 char file_contents[256000];
@@ -111,6 +113,173 @@ static void run_test(const char *prog_name)
 	file_reader__destroy(skel);
 }
 
+/* How many of the pages of @map are in the page cache */
+static int resident_pages(void *map, size_t len)
+{
+	unsigned char vec[(sizeof(file_contents) + 4095) / 4096] = {};
+	int i, nr = 0, page_sz = sysconf(_SC_PAGESIZE);
+
+	if (!ASSERT_OK(mincore(map, len, vec), "mincore"))
+		return -1;
+	for (i = 0; i < (len + page_sz - 1) / page_sz; i++)
+		nr += vec[i] & 1;
+	return nr;
+}
+
+/*
+ * Make the test's file in @dir and try its file system: the pages have to go
+ * when they are dropped, come in when read-ahead is asked for from here, and
+ * stay when the file is mapped, which is how the program is run. Return the
+ * file with its pages dropped, *@ino its inode number and *@whole a mapping of
+ * it for mincore(), or -1 and *@why.
+ */
+static int readahead_test_file(const char *dir, void **whole, __u64 *ino, const char **why)
+{
+	struct statfs sfs;
+	struct stat st;
+	char path[64];
+	void *map;
+	int fd, i;
+	bool ok;
+
+	*whole = MAP_FAILED;
+	snprintf(path, sizeof(path), "%s/file_reader_readahead_XXXXXX", dir);
+	fd = mkstemp(path);
+	if (fd < 0) {
+		*why = "can't make a file";
+		return -1;
+	}
+	/*
+	 * Ask about the file while it has a name. QEMU's 9p server used to look
+	 * an open file up by its name, so that fstat() failed with ENOENT after
+	 * unlink().
+	 */
+	*why = "can't write or stat the file";
+	ok = write(fd, file_contents, sizeof(file_contents)) == sizeof(file_contents) &&
+	     !fsync(fd) && !fstatfs(fd, &sfs) && !fstat(fd, &st);
+	unlink(path);
+	if (!ok)
+		goto unsuitable;
+	*ino = st.st_ino;
+	/* the program is given an overlayfs file, whose own mapping never holds a page */
+	*why = "overlayfs stores a file's pages in the underlying file";
+	if (sfs.f_type == OVERLAYFS_SUPER_MAGIC)
+		goto unsuitable;
+
+	/* never touched, so it keeps no page in memory; it is there for mincore() */
+	*why = "can't map the file";
+	*whole = mmap(NULL, sizeof(file_contents), PROT_READ, MAP_PRIVATE, fd, 0);
+	if (*whole == MAP_FAILED)
+		goto unsuitable;
+
+	*why = "the file system didn't drop the file's pages";
+	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
+	if (resident_pages(*whole, sizeof(file_contents)))
+		goto unsuitable;
+
+	/* one call reads a part of the file at most, which is enough to tell */
+	*why = "the file system doesn't read pages ahead into the page cache";
+	posix_fadvise(fd, 0, 0, POSIX_FADV_WILLNEED);
+	for (i = 0; i < 100 && !resident_pages(*whole, sizeof(file_contents)); i++)
+		usleep(10000);
+	if (resident_pages(*whole, sizeof(file_contents)) <= 0)
+		goto unsuitable;
+
+	*why = "the file system drops a file's pages when it is mapped";
+	map = mmap(NULL, 1, PROT_READ, MAP_PRIVATE, fd, 0);
+	if (map != MAP_FAILED)
+		munmap(map, 1);
+	if (map == MAP_FAILED || resident_pages(*whole, sizeof(file_contents)) <= 0)
+		goto unsuitable;
+
+	/* read it all, so that no read-ahead is under way when the pages are dropped */
+	*why = "the file system didn't drop the file's pages";
+	if (pread(fd, file_contents, sizeof(file_contents), 0) != sizeof(file_contents))
+		goto unsuitable;
+	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
+	if (resident_pages(*whole, sizeof(file_contents)))
+		goto unsuitable;
+	return fd;
+
+unsuitable:
+	if (*whole != MAP_FAILED)
+		munmap(*whole, sizeof(file_contents));
+	*whole = MAP_FAILED;
+	close(fd);
+	return -1;
+}
+
+/*
+ * Write a file, have its pages dropped, and map it until the program's read of
+ * the page cache stops failing with -EFAULT. The program asks for read-ahead
+ * after each failure, so the pages have to come in.
+ */
+static void run_readahead_test(void)
+{
+	static const char * const dirs[] = { ".", "/tmp" };
+	int page_sz = sysconf(_SC_PAGESIZE);
+	int nr_pages = (sizeof(file_contents) + page_sz - 1) / page_sz;
+	int err = 0, fd = -1, i, asked = 0;
+	struct file_reader *skel = NULL;
+	void *map, *whole = MAP_FAILED;
+	struct bpf_program *prog;
+	const char *why = "";
+	__u64 ino = 0;
+
+	if (!ASSERT_OK(initialize_file_contents(), "initialize file contents"))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(dirs) && fd < 0; i++)
+		fd = readahead_test_file(dirs[i], &whole, &ino, &why);
+	if (fd < 0) {
+		printf("%s:SKIP:no file system to test on, the last because %s\n", __func__, why);
+		test__skip();
+		return;
+	}
+
+	skel = file_reader__open();
+	if (!ASSERT_OK_PTR(skel, "file_reader__open"))
+		goto cleanup;
+
+	bpf_object__for_each_program(prog, skel->obj)
+		bpf_program__set_autoload(prog,
+					  !strcmp(bpf_program__name(prog), "on_mmap_readahead"));
+
+	memcpy(skel->bss->user_buf, file_contents, sizeof(file_contents));
+	skel->bss->pid = getpid();
+	skel->bss->readahead_ino = ino;
+
+	if (!ASSERT_OK(file_reader__load(skel), "file_reader__load") ||
+	    !ASSERT_OK(file_reader__attach(skel), "file_reader__attach"))
+		goto cleanup;
+
+	for (i = 0; i < 1000; i++) {
+		map = mmap(NULL, 1, PROT_READ, MAP_PRIVATE, fd, 0);
+		if (!ASSERT_NEQ(map, MAP_FAILED, "mmap"))
+			goto cleanup;
+		munmap(map, 1);
+		err = skel->bss->readahead_read_err;
+		if (err != -EFAULT)
+			break;
+		/* its work item is still in use, or others have the superblock's share */
+		if (skel->bss->readahead_err != -EALREADY && skel->bss->readahead_err != -EBUSY &&
+		    !ASSERT_OK(skel->bss->readahead_err, "bpf_file_readahead"))
+			goto cleanup;
+		asked++;
+		usleep(10000);
+	}
+
+	ASSERT_EQ(skel->bss->err, 0, "err");
+	ASSERT_EQ(err, 0, "readahead_read_err");
+	ASSERT_GT(asked, 0, "times read-ahead was asked for");
+	ASSERT_EQ(resident_pages(whole, sizeof(file_contents)), nr_pages, "resident pages");
+	ASSERT_EQ(skel->bss->run_success, 1, "run_success");
+cleanup:
+	file_reader__destroy(skel);
+	munmap(whole, sizeof(file_contents));
+	close(fd);
+}
+
 void test_file_reader(void)
 {
 	if (test__start_subtest("on_open_expect_fault"))
@@ -125,6 +294,12 @@ void test_file_reader(void)
 	if (test__start_subtest("on_open_sleepable_first"))
 		run_test("on_open_sleepable_first");
 
+	if (test__start_subtest("on_open_readahead_too_early"))
+		run_test("on_open_readahead_too_early");
+
+	if (test__start_subtest("on_mmap_readahead"))
+		run_readahead_test();
+
 	if (test__start_subtest("negative"))
 		RUN_TESTS(file_reader_fail);
 }
diff --git a/tools/testing/selftests/bpf/progs/file_reader.c b/tools/testing/selftests/bpf/progs/file_reader.c
index 1318b8e0845ca..187a34677630e 100644
--- a/tools/testing/selftests/bpf/progs/file_reader.c
+++ b/tools/testing/selftests/bpf/progs/file_reader.c
@@ -30,6 +30,10 @@ int err, run_success = 0;
 __u64 beyond_eof_offset;
 bool done;
 
+/* on_mmap_readahead: the file to read, what its last read and read-ahead call returned */
+__u64 readahead_ino;
+int readahead_read_err, readahead_err;
+
 static int validate_file_read(struct file *file);
 static int task_work_callback(struct bpf_map *map, void *key, void *value);
 static int sleepable_second_callback(struct bpf_map *map, void *key, void *value);
@@ -187,6 +191,65 @@ int on_open_sleepable_first(void *c)
 	return 0;
 }
 
+/* file_open runs before ->open(), and read-ahead is only for a file that is open */
+SEC("lsm.s/file_open")
+int BPF_PROG(on_open_readahead_too_early, struct file *file)
+{
+	if (bpf_get_current_pid_tgid() >> 32 != pid)
+		return 0;
+
+	if (bpf_file_readahead(file, 0, 1) != -EBADF)
+		err = 14;
+	else
+		run_success = 1;
+	return 0;
+}
+
+/*
+ * Mapping the test's file runs this. A reader made under bpf_rcu_read_lock()
+ * looks in the page cache alone. When it finds no pages, bpf_file_readahead()
+ * has a worker bring them in for the next run.
+ */
+SEC("lsm.s/mmap_file")
+int BPF_PROG(on_mmap_readahead, struct file *file)
+{
+	__u32 user_buf_sz = sizeof(user_buf);
+	struct bpf_dynptr dynptr;
+	int ret, i;
+
+	if (bpf_get_current_pid_tgid() >> 32 != pid || !file ||
+	    file->f_inode->i_ino != readahead_ino)
+		return 0;
+
+	/* an empty part, and one that runs past the largest offset */
+	if (bpf_file_readahead(file, 0, 0) != -EINVAL ||
+	    bpf_file_readahead(file, ~0ULL, 2) != -EINVAL) {
+		err = 10;
+		return 0;
+	}
+
+	bpf_rcu_read_lock();
+	ret = bpf_dynptr_from_file(file, 0, &dynptr);
+	bpf_rcu_read_unlock();
+	if (!ret)
+		ret = bpf_dynptr_read(tmp_buf, user_buf_sz, &dynptr, 0, 0);
+	bpf_dynptr_file_discard(&dynptr);
+	readahead_read_err = ret;
+	if (ret == -EFAULT)
+		readahead_err = bpf_file_readahead(file, 0, user_buf_sz);
+	if (ret)
+		return 0;
+
+	bpf_for(i, 0, user_buf_sz) {
+		if (tmp_buf[i] != user_buf[i]) {
+			err = 11;
+			return 0;
+		}
+	}
+	run_success = 1;
+	return 0;
+}
+
 /* Called in a sleepable context, read 256K bytes, cross check with user space read data */
 static int task_work_callback(struct bpf_map *map, void *key, void *value)
 {
diff --git a/tools/testing/selftests/bpf/progs/file_reader_fail.c b/tools/testing/selftests/bpf/progs/file_reader_fail.c
index 3bb9e2612f8f3..807ae3d48c6df 100644
--- a/tools/testing/selftests/bpf/progs/file_reader_fail.c
+++ b/tools/testing/selftests/bpf/progs/file_reader_fail.c
@@ -12,6 +12,9 @@ char _license[] SEC("license") = "GPL";
 int err;
 void *user_ptr;
 
+void bpf_rcu_read_lock(void) __ksym;
+void bpf_rcu_read_unlock(void) __ksym;
+
 SEC("lsm/file_open")
 __failure
 __msg("Unreleased reference id=")
@@ -110,3 +113,39 @@ int use_file_dynptr_slice_after_put_file(void *ctx)
 	bpf_put_file(file);
 	return 0;
 }
+
+SEC("lsm/file_open")
+__failure
+__msg("program must be sleepable to call sleepable kfunc bpf_file_readahead")
+int readahead_where_it_may_not_sleep(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	struct file *file = bpf_get_task_exe_file(task);
+
+	if (!file)
+		return 0;
+
+	/* this should fail - the kfunc is for programs that may sleep */
+	bpf_file_readahead(file, 0, 1);
+	bpf_put_file(file);
+	return 0;
+}
+
+SEC("lsm.s/file_open")
+__failure
+__msg("kernel func bpf_file_readahead is sleepable within rcu_read_lock region")
+int readahead_in_rcu_section(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	struct file *file = bpf_get_task_exe_file(task);
+
+	if (!file)
+		return 0;
+
+	/* this should fail - an RCU section may not sleep either */
+	bpf_rcu_read_lock();
+	bpf_file_readahead(file, 0, 1);
+	bpf_rcu_read_unlock();
+	bpf_put_file(file);
+	return 0;
+}
