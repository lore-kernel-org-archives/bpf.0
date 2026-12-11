Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005980;
	b=vvazhUVTH1hoTVUIp9c3KWyy3TilzVkxNpfGpZ9aEAvEfdfMAuN0jJnzeKILMFzGcvgc
	 IG5kmL22dFybc/ZaA1FPToBXgQ/Gy5SGTMzzbAx86iNRC4TkjiBdXJYV+JDdTJm0qaJOv
	 M2fGhnP/J+Cf/MTQ5blUW88+eaVrJSChScjG0d++azaA8sA/H6DPPIk01vFFL4TRo0NTd
	 TvkgiVweUIabY3cTztGev8C999nOXq0rxt6SKWBxCxqqCXkIUeNERhzZp1IIYraLfe8y4
	 hAZopSMhnfzVImhrKiPi1VIsW+i+F+Ph1CUI8S3BGz70SP0TkdET/At1iYBXuUzFNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005980;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oqkJzcfcXKLuLcbFe9sk+XL846zjL7vmxioi+kPdMZA=;
	b=3lca9gg9tLNJ76n7fQ8iBwRAa7RCIleHL/LB9sH/JxJo8mM2ghTCAeYmLo3fDU4ly35c
	 eZLPyUY6ss8fnoQsd2I34xiH/qk8KOJYCKtXXPKn1/VFGl+z0FW5+eDRwG8NF2qS0HC0k
	 PC8lipy1yfmU3Y71d5tx6OOWa8lRxJzFJaE6xZFkoow8GSMQ4rlbdq4xE7yuCVxD8kiQG
	 vDtakSPJ3iKLOEDecO71n6ye/EzLkk0/c8sY7teMjFABeLkTc2hkdAv053GQQa8EjK/PK
	 CMp1mv9fnLNpRvlWzEVIRqJVUwYjt5FolAJafs/wuLOna3fRUosDSp98Wl8u9DjUf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OSiJG65F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kT4TzUzh;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE92606A6BC
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE92606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OSiJG65F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kT4TzUzh
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id AFDE71301F6E
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 11:19:39 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:19:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797005976;
	 x=1797009576; bh=oqkJzcfcXKLuLcbFe9sk+XL846zjL7vmxioi+kPdMZA=; b=
	OSiJG65FXg6FPVvRmNPhZCJh3NeeUsJyHi9nWbXHBvXbFfnbk7oV7OIsX+xqwet7
	F13Z0Jvtci+LoRZTddtUAZqt1prM2xic7tHiZgFryT+aEa2Yp70kq8XnvGkvs2og
	DBGuGm6bEl/7ZYgdmP/TqSLn2tyCaScri4H1l/ezjtQi0CcdcAqCNqfQWparpfAx
	ARV0mR6POblAzux5WWd0QeTPNbP382OdiiC/ir11Ke0Y22JSJUUJkIiRJiNFlpOS
	MmfM2Gk5Kn+Ac4Bcvd1a3Dh8hBtzIBI7SjD5B2spFyyYFaSuVKKLrndv1LiMeX6V
	PfGjPZdoJXoW+e6WpmjZGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797005976; x=
	1797009576; bh=oqkJzcfcXKLuLcbFe9sk+XL846zjL7vmxioi+kPdMZA=; b=k
	T4TzUzh5GwfbBdOk1RfALywIhUDfBlFY5JeV4sbZfnHHlUViKVtntmRQsjKYTraK
	a0DeZk+K1+3JqqGn+bP7X04ZTKCf55kLlpqkGyPxfZeq4n5MrOawPIazIq08X7Sd
	1J3gboz1f+Hmq0KAfnCzcqZIVSzoEWV8kNz7gqBK0WKCzZqLE5d2kqgvmvAt/jCf
	lTK0heNO7gTNBOsZj+nyFvYCWmUzbW+TMBuycRObkgx7TrQUCs+GtG45R5sxy1ta
	LfSEcWJXO+He/X/JMMMoqmIHuQY/iA5+VQt3RwvFcoYGgxgzvDQSE/lb+MCUtkwI
	ewQeaupwqzFJS2jkHaDeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005976; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Z9PwVY0wRhlNDUGKtdIM0HJSNnb2MSJ5ydHoMhUm5i1Pxii
	CBuayZfEhaZ07SR2kKru3AVd7Vll5TG4U0K/3lKS3Ff3OBhePY8LzOVPkLMLEcfK
	h3iMs+t0jjdIt5ViLhA31YDn5EBqe8DlKjPDXdOstYG2+CWB7wC17BZyof4YpDxQ
	MOvcmGo26P+RT7WXAFMru2o71SLKsGmWZ+ozEBlFVwZ6ILGnjNJ5ylio9eoxRaqn
	/OPcM052mV3/s9u72UhN8mAANBCX6D2Ql7+U50Q3BVYtbd7bWW7uurL9sFw3+gKx
	8L0a8gtj8pTzIVDGTV+FiIAnOxG9aic6O3S+hOQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:k0W046+VagpQIOK0A7CIsAbNz2sGrH72N14pFveYqZQ=:1C778Hc/Ap4mY5E6cA0mXBotoRsDOjvx+aoTLTEGsmc=;
X-ME-Sender: <xms:mCIca5778_2eloKP3tPcS3P8u_PV4qGnL1qtV2_2ozuyGBaXo82Gcw>
    <xme:mCIcaxvqKCqyQMRWYz_yb6c1n1Zwk_YJ46RCNhpBjcLvXd1cMYI_IQRYrkDbWvvij
    ipMWDk6ilIX7AZlggaGUq3lzyjYDqNBC_5hpmFUs3FH_QB7SZjH9ZcQ>
X-ME-Proxy-Cause: dmFkZTE875LGTfMhwKQynylEZ3HcD+97J1BmOmihoqX3INI+tEvEbhTO0Air/w7ZpWGqsP
    wt6p+CyuHTw+mPjOyIS8c/NLjBKbdMOaKgFDf83aWSX+8Ik7HCCN0U8Xcg8G/zTIpDhexo
    rygzSFxmFufLhkpcZanEqWPjZaoV68Oxv6JuVxgbBfBA8Vwrzo49AdIbLVxwkxR9xkYn4d
    bN4VL5BXfgbIGsYYjCRLqAGjb44IR+EeTa4UeTVn/sJNGicHBx2ksnpSIqMxlkiR2u/qg+
    ZyB79kmsuTAhyERb0vrhFQ87phoflkzjoc74koraUE++n/sf04dGH/2H0lfY9OuDA2e2VP
    wqCW6MqkqgfRHCLa+V3mkUAEuCno6upPJOQskMAk+Sw34bbYq1ZrEzkvsBcuueH0QQYRr+
    rYrlx1CZ6a1Dsuwmvww9ongeBaDVylOAhioh/cWOCutAt0Jinz9ffZ/lgORcsul3mLyJNM
    IKxwPDe3ZHJjMJ4jcLNEJ9t6RqH6Wx3r50HOSADE4eoxUGx/f9RObqcw2LAof2nu3mHP3e
    523th7GlS9bpxmMJIMLiHhAn3SZjuKOGURPVl+vi0H2LRmLCKfFul7Fk1wrXQqYRDi1L41
    C6B7IJ1QR+uFrm42JJ0p7e8IqJfouqlaCgaomM0i46TB+kLoxI/2etTxhz4Q
X-ME-Proxy: <xmx:mCIca95wUIk9kTHPIGU-wtXYaczz0Ey34ZuV58DR0UJHy2cuiGZ5AA>
    <xmx:mCIca_x1oE_a2bL6srbW1wG019JuWsHY5zsl6N5qoxO5oQNDEw66gQ>
    <xmx:mCIcayC1zrVDS6JRlcG83JwlXwyV3ippihUMJjZVQt7nD5YaOf2Mng>
    <xmx:mCIca4Ou4OUH1yPIx7KtT5yYVmcaFdOc85o_ekqjgMNI8U6NguEXAA>
    <xmx:mCIca64_FS_pMuivqAkR7Hy8NxzNxsPl10cANZsP7k1-0LAsSsezQkwa>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4F3ACB6006E; Fri, 11 Dec 2026 11:19:36 -0500 (EST)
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
X-ThreadId: AEW-PY8GiuFN
Date: Fri, 11 Dec 2026 11:19:15 -0500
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
Message-Id: <20261210-b4-bpf-file-readahead-v1-2-16e5cdd35dfd@bacik.io>
In-Reply-To: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
References: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
Subject: [PATCH bpf-next 2/2] selftests/bpf: test bpf_file_readahead()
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
 .../selftests/bpf/prog_tests/file_reader.c    | 169 ++++++++++++++++++
 .../testing/selftests/bpf/progs/file_reader.c |  63 +++++++
 .../selftests/bpf/progs/file_reader_fail.c    |  39 ++++
 3 files changed, 271 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/file_reader.c b/tools/testing/selftests/bpf/prog_tests/file_reader.c
index e59c6c87e9d564..ee22694bccb949 100644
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
@@ -111,6 +113,167 @@ static void run_test(const char *prog_name)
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
+ * file with its pages dropped and *@whole a mapping of it for mincore(), or -1
+ * and *@why.
+ */
+static int readahead_test_file(const char *dir, void **whole, const char **why)
+{
+	struct statfs sfs;
+	char path[64];
+	void *map;
+	int fd, i;
+
+	*whole = MAP_FAILED;
+	snprintf(path, sizeof(path), "%s/file_reader_readahead_XXXXXX", dir);
+	fd = mkstemp(path);
+	if (fd < 0) {
+		*why = "can't make a file";
+		return -1;
+	}
+	*why = "can't write the file";
+	if (write(fd, file_contents, sizeof(file_contents)) != sizeof(file_contents) ||
+	    fsync(fd) || fstatfs(fd, &sfs))
+		goto unsuitable;
+	unlink(path);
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
+	unlink(path);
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
+	struct stat st;
+
+	if (!ASSERT_OK(initialize_file_contents(), "initialize file contents"))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(dirs) && fd < 0; i++)
+		fd = readahead_test_file(dirs[i], &whole, &why);
+	if (fd < 0) {
+		printf("%s:SKIP:no file system to test on, the last because %s\n", __func__, why);
+		test__skip();
+		return;
+	}
+	if (!ASSERT_OK(fstat(fd, &st), "fstat"))
+		goto cleanup;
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
+	skel->bss->readahead_ino = st.st_ino;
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
@@ -125,6 +288,12 @@ void test_file_reader(void)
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
index 1318b8e0845cae..187a34677630e1 100644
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
index 3bb9e2612f8f39..807ae3d48c6df4 100644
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
