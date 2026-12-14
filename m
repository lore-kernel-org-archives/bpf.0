Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260992;
	b=xtXZW+d3YlGLvtX992Hq6GvTosKuCiN8YIQ7/vbE1Zp+Gcphi4uHzYfSVdmiK9aUjufO
	 ywVhPAbPQ/6ItLDvrzLqB9HlM0ENlyT+fne/q3bGq9VTBmvpGu+dSKcxafp0vCn5fhzIK
	 3t30PbJrICmXMjGXW6XemgHSqu7vZt4su4Lip2NxrwMlItBNBA/FdxpPl7h06c+ZViyGS
	 ILdM0Y2fgGIzilyRmba/sne4Ye8yxzvSFCNpsghUZ+qz57GTLHctqJg9CbBmjCxX6Q9m8
	 bPMgpQ09nD+pRSo/bIU70tKvMOH4QlsPXyciXJ4adg8wJHB3DMiksuz8gCjnd5NDFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260992;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=q9VRrltu/Ae1eaIxHfdjA8KmcJpFqste+dCeTsTsUqc=;
	b=G3XVuaB2x3mfQumuv+xkvTmD0SXRWH6DYXC4nFadl6crKlLEIquNKdK05O4opV5TXJMw
	 VWlR6HuOF0j+lYeds0TlIO9PKIwRiYYVVRNuXcnRT1oojf1XY3C32VCijBeUGZ/fuM3BI
	 7PasSnIuJDLLiyETYon/fp6vs2rABWYiAP73XwV6Iu0oIc3nKTeTHxOMgzr1GztvRESEi
	 xOQqQSu5I0fz5HJB/flYsI0DfD3o1KUg6UnKVwmAZ9wSovQ4vfUtisP46YdYe9RUbdjJj
	 WuGc5PemhVNADd+xLlGi63z7dFYJoEb4fHjwzsZIghRfL0nT3qyxZDWyLv5C4rynBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PuxokVCL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ys4SEyuE;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F28606A698
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F28606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PuxokVCL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ys4SEyuE
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 9CB8A13802D8
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:09:49 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:09:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260989;
	 x=1797264589; bh=q9VRrltu/Ae1eaIxHfdjA8KmcJpFqste+dCeTsTsUqc=; b=
	PuxokVCL2iNHWvutFDGO7tHDL4EFl0HiC5cqLp9M2S8eKZwVPtiPLqNj0YGaF+pR
	6tC97TUbpafs8A9/6miCsSTnz4KllJqBv+FQFZBJ/LugMdoPML4MRaqMzC51PRI3
	BNWfPvYHhEvmv80C86DbR2h66kV0FVTwl1I2VYh92DyU7w7max6m0BzNAAj6f1sG
	cVaWk6SYPHpsY6HJXjpiWQOK08HzNhdFdiIVgurh0bQs7rqQRjUyKsX47OtRsYzT
	6C4h92gsrYOmCCoQthM/ruz7lMKqH9n4c+h1K75lsRV04s+r7sbge2cm5D4hkrBR
	JKPisUxcqRnwQEPchQodWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260989; x=
	1797264589; bh=q9VRrltu/Ae1eaIxHfdjA8KmcJpFqste+dCeTsTsUqc=; b=y
	s4SEyuEloq0tTs9EIBYO/PleRHATouI+4cifkfhswfbvni3UdJ7/BTTWSDkozChn
	HJzzsCF3ldZNm1S4iS9UtveT0krDOZBDiIjGq8BXW9igZ9HUvK73ALsA0QJPA74L
	TmlKNqqzYAj0msLZSvcYITRkj+aweqY6KNNl65SzjPXyg9FnSmmyYNDwB2RYsDZy
	WDGlLSXq+XUAz3GVRFIvYyhpPdf/F15KG3AnigLCx0YefZ+fVuGLyKmSJLINw3as
	AdDcLP5IBzTRmBESfvFbiPL7ECpHP2P3PDHNc3VAtpc+mJr0f3fW/eznM28Ivst3
	akCorh15LWeespBUmExWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260989; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fOzZ/sKqLg7tcvDbCcXBs50sZ/ScnxTZm+wpXHT33nOcg1g
	dwkjouEIPDghc4JMTUeT/QpSnTr6UlXdEzkmG1qq07KoT2hK9/qcanku8j06Tb9Q
	0gsfYZuOEk3Vz6zyjVf/qi6d1L2UomkIkY68HCZFj6uKgXxqG5bQG0yyK/Qn0rge
	onBmJOWAXZ5og0mm/MKQlcAZ8tjIZL2TuJYlS/oTHF0kY+9f+zgJnfdTR390jkm5
	vKjohYM/id9dpewP2VNTUBZ6vhlQYWqwyhm1YHQXR+nkNFcfmoIjvLNDo7sOiBKj
	yEvaATRm7G2K2S2euzmdcjWNvmKHzJJJ4mQQ7bg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:k+jVW5oYvFz6AHcG4TL2/H6LEkFO0idqQ7o6Kvt9piI=:Nx8p1qiZcxFSDdKgpYScvUL6NwZPIk8hR2KSgjImJ34=;
X-ME-Sender: <xms:vQYgazprdsLyap_x0Nwa8ZQ-JSiU-XAmcqpnnkjuWa-nF4Ad_QHQ0Q>
    <xme:vQYga4eXyDFciFBd4AK1N3VCsG8Ut-4zP99AZ90EJAHs6uLP6JJh8q9M_y3OX9GdP
    n7C6Qv8DHR4rsKf9SC9Qd_WP86z40dCKzfwBQLmPURksk-WiGDbH1xpbA>
X-ME-Proxy-Cause: dmFkZTFf567mRmuFTm3ucHhTTwHKQm86lkvv8j230Lbt9sDyiHbjwqb7gMaFq4WNPa9BsS
    3kICdgiYw+ClhYBqzz+eVMlRLPMoc3wAbkkCImMZ7MTZiWkEUH0irFX2lGLtS6l5z2zg00
    sFdwg+slrdcVC9cjdvI7l1IC1cbnY8WxN037wKE3kT0KeHcx4EEIYFyixZD+LP1rjV6XmI
    804kaE+ZqjuZetMEofIHATRjj9QWV0Ya7exaa0CxGEG95iLsqp+degVNzJs8WA+yQyv/m5
    X9VNJMyVoHCuyiHvThDy/AwNawul2nBt6T9g9cviArkfL/pEcfPe3xCuI9IwSTUagM/dGU
    YiHHbsOgJLIeogRDknHc7RSfSGVytRF2PiN6fZXD5c888PQD38W1NxqC8bExMUWlihKMGW
    SkjGrl/nfHBd6/jjym9WzS8U3UknaXlPO1ATHhxnm/9mjkZZhB9A9il0ChX2zSMIQ1fmGq
    QPm3NkIqh4cEEi3rBgZFr+tlPVCMPUOYZgvCzqirdd8hN2H70FV9GHivBZMqIeqJfOBlID
    8vX4o+kqsy2e8L1yBdgnYoaH6pQXeh5ELFh2RewS2hYoS+wYhp7C60z57jETu3cVsxq05b
    VJC3hV8GD1hUYLAS2aKXUu+uk5GqPRvOyGHtdVzdeAF6pnMLgCHPl+MV6LJg
X-ME-Proxy: <xmx:vQYgazpFAmDbKtKt1dZe4PQZfofwGndx7DockhrG8KttrWV9VcPVCw>
    <xmx:vQYgayiJ8goJ0UAKKKNBhv2HGWkAQbtS6ifx1H4DI9FJuVBRDmUYtg>
    <xmx:vQYga9xmigm-n0xVdFHrlPs5oEY97Rw1egtofl-aWRxDUP7PAAztLg>
    <xmx:vQYga49Dyg_vIVYEaIGwydu0QZTVlu_b9Fj5OGkXklxWKRWupH0msQ>
    <xmx:vQYga_uJPRdipw0Ua55HZzD5HvMwf_osBrfqa3qbGUODrzIHd3epZ4Qe>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 17EF9B6006E; Mon, 14 Dec 2026 10:09:49 -0500 (EST)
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
Date: Mon, 14 Dec 2026 10:09:28 -0500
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
Message-Id: <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
In-Reply-To: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
References: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
Subject: [PATCH bpf-next v2 1/2] bpf: add bpf_file_readahead()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If a sleepable program reads a file with bpf_dynptr_from_file(), it waits
for the file system under rcu_read_lock_trace().  Until the read is done,
no sleepable program gets freed and nobody can detach a kprobe.  That's
forever if the file is on FUSE and the server doesn't answer.

A program that creates the dynptr under bpf_rcu_read_lock() only reads
what's in the page cache, so it never waits.  But then there's no way to
get the rest of the file into the page cache.

Add bpf_file_readahead(), which has a worker call vfs_fadvise() with
POSIX_FADV_WILLNEED, so that the program can try again later.  The worker
uses the credentials of the file's opener, and charges the cgroups of the
task that the program runs in.

The worker may wait for the file system for a long time too, so there are
only 32 work items, and one super block can't have more than 8 of them.
If there's none left, bpf_file_readahead() returns -EBUSY.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 kernel/bpf/helpers.c | 190 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 190 insertions(+)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index af452e8294938..5bb80a3ff8288 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2011-2014 PLUMgrid, http://plumgrid.com
  */
+#include <linux/backing-dev.h>
 #include <linux/bpf.h>
 #include <linux/bpf_unwind.h>
 #include <linux/btf.h>
@@ -15,8 +16,10 @@
 #include <linux/uidgid.h>
 #include <linux/filter.h>
 #include <net/xdp.h>
+#include <linux/cred.h>
 #include <linux/ctype.h>
 #include <linux/jiffies.h>
+#include <linux/kthread.h>
 #include <linux/pid_namespace.h>
 #include <linux/poison.h>
 #include <linux/proc_ns.h>
@@ -31,9 +34,14 @@
 #include <linux/task_work.h>
 #include <linux/irq_work.h>
 #include <linux/buildid.h>
+#include <linux/fadvise.h>
+#include <linux/file.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/limits.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
+#include <linux/sizes.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -5182,6 +5190,172 @@ __bpf_kfunc int bpf_dynptr_file_discard(struct bpf_dynptr *dynptr)
 	return 0;
 }
 
+/*
+ * Read-ahead for bpf_file_readahead(). A worker can wait for a long time, for
+ * a lock of the file system or a FUSE server, so the work items are few and
+ * have a queue of their own. An inode takes one at a time and a superblock 8 of
+ * the 32.
+ */
+#define BPF_FILE_RA_NR		32
+#define BPF_FILE_RA_PER_SB	8
+#define BPF_FILE_RA_MAX_LEN	SZ_64M
+
+struct bpf_file_ra {
+	struct work_struct work;
+	/*
+	 * Whose work item this is, under bpf_file_ra_lock, NULL if it is free.
+	 * The worker's last fput can free them: compare, do not dereference.
+	 */
+	struct inode *inode;
+	struct super_block *sb;
+	/* Written before the work is queued, for the worker. */
+	struct file *file;
+	struct mem_cgroup *memcg;
+	struct cgroup_subsys_state *blkcg_css;
+	loff_t offset;
+	loff_t len;
+};
+
+static struct bpf_file_ra bpf_file_ra_tab[BPF_FILE_RA_NR];
+static DEFINE_SPINLOCK(bpf_file_ra_lock);
+static struct workqueue_struct *bpf_file_ra_wq;
+
+static void bpf_file_ra_work(struct work_struct *work)
+{
+	struct bpf_file_ra *ra = container_of(work, struct bpf_file_ra, work);
+	struct cgroup_subsys_state *blkcg_css = ra->blkcg_css;
+	struct mem_cgroup *memcg = ra->memcg, *old_memcg;
+	loff_t off = round_down(ra->offset, PAGE_SIZE);
+	struct file *file = ra->file;
+	const struct cred *old_cred;
+	loff_t end, step, len;
+
+	/* vfs_fadvise() reads the larger of ra_pages and the device's I/O size at most. */
+	step = (loff_t)max_t(unsigned long, file->f_ra.ra_pages,
+			     inode_to_bdi(file->f_mapping->host)->io_pages) << PAGE_SHIFT;
+	end = min(ra->offset + ra->len, i_size_read(file_inode(file)));
+	if (!step)
+		end = off;
+
+	/*
+	 * A FUSE server is sent the ids of whoever asks, so ask as the file's
+	 * opener. Charge the pages and the I/O to the cgroups of the task that
+	 * the program ran in.
+	 */
+	old_cred = override_creds(file->f_cred);
+	old_memcg = set_active_memcg(memcg);
+	if (blkcg_css)
+		kthread_associate_blkcg(blkcg_css);
+	while (off < end) {
+		len = min(end - off, step);
+		if (vfs_fadvise(file, off, len, POSIX_FADV_WILLNEED))
+			break;
+		off += len;
+		cond_resched();
+	}
+	if (blkcg_css)
+		kthread_associate_blkcg(NULL);
+	set_active_memcg(old_memcg);
+	revert_creds(old_cred);
+
+	/*
+	 * A last reference's ->release() can wait for a server. fput() would
+	 * leave that to the one work item that runs all of the host's delayed
+	 * fputs. Here it stays in the table: this thread holds no lock and
+	 * nothing flushes its queue. What ->release() puts in turn still goes there.
+	 */
+	__fput_sync(file);
+	mem_cgroup_put(memcg);
+	if (blkcg_css)
+		css_put(blkcg_css);
+
+	spin_lock(&bpf_file_ra_lock);
+	ra->inode = NULL;
+	spin_unlock(&bpf_file_ra_lock);
+}
+
+/**
+ * bpf_file_readahead() - Start read-ahead of a part of a file without waiting
+ * @file: a regular file, the one whose mapping holds its pages
+ * @offset: where in the file the part starts
+ * @len: its length in bytes; only the first 64 MiB are read
+ *
+ * Has a worker ask for read-ahead the way posix_fadvise(POSIX_FADV_WILLNEED)
+ * does, and returns without waiting. A later read of a file dynptr that looks
+ * in the page cache alone can then find the pages. The worker holds a
+ * reference to @file until it has asked. The pages and the I/O are charged to
+ * the cgroups of the task that the program runs in, which for a bpf_wq
+ * callback are the root's.
+ *
+ * A vm_file is such a file. A file that was opened by name on a file system
+ * that keeps its pages in another file is not. Of those only an overlayfs file
+ * is refused. An erofs file that shares its pages, or a FUSE passthrough file,
+ * is accepted and its reads go on failing. A read-ahead that fails leaves
+ * pages that a later call does not read again. So a program should not call
+ * this for the same pages without end.
+ *
+ * Return: 0 if the read-ahead is queued, which does not promise the pages,
+ * -EALREADY if one for this inode is not done yet and this one is dropped,
+ * -EBUSY if the work items or the superblock's share of them are in use,
+ * -EBADF if @file is not open for reading, -EINVAL if it is not a regular file
+ * or is an overlayfs file, @len is 0 or @offset + @len overflows, -ENOMEM if
+ * there is no workqueue.
+ */
+__bpf_kfunc int bpf_file_readahead(struct file *file, u64 offset, u64 len)
+{
+	struct inode *inode = file_inode(file);
+	struct bpf_file_ra *ra = NULL;
+	int i, ret = 0, sb_cnt = 0;
+
+	/* An lsm.s/file_open program runs before ->open(), and the worker needs an open file. */
+	if (!(file->f_mode & FMODE_OPENED) || !(file->f_mode & FMODE_READ))
+		return -EBADF;
+	/* overlayfs passes the advice on to a file that the reader of @file does not look in. */
+	if (!S_ISREG(inode->i_mode) || (file->f_path.dentry->d_flags & DCACHE_OP_REAL))
+		return -EINVAL;
+	if (!len || offset > LLONG_MAX || len > LLONG_MAX - offset)
+		return -EINVAL;
+	if (!bpf_file_ra_wq)
+		return -ENOMEM;
+	len = min_t(u64, len, BPF_FILE_RA_MAX_LEN);
+
+	spin_lock(&bpf_file_ra_lock);
+	for (i = 0; i < BPF_FILE_RA_NR; i++) {
+		struct bpf_file_ra *cur = &bpf_file_ra_tab[i];
+
+		if (!cur->inode) {
+			ra = ra ?: cur;
+			continue;
+		}
+		if (cur->inode == inode) {
+			ret = -EALREADY;
+			break;
+		}
+		if (cur->sb == inode->i_sb)
+			sb_cnt++;
+	}
+	if (!ret && (!ra || sb_cnt >= BPF_FILE_RA_PER_SB))
+		ret = -EBUSY;
+	if (!ret) {
+		ra->inode = inode;
+		ra->sb = inode->i_sb;
+	}
+	spin_unlock(&bpf_file_ra_lock);
+	if (ret)
+		return ret;
+
+	/* The worker isn't queued yet, so it can't read these. */
+	ra->file = get_file(file);
+	ra->offset = offset;
+	ra->len = len;
+	ra->memcg = get_mem_cgroup_from_mm(current->mm);
+#ifdef CONFIG_BLK_CGROUP
+	ra->blkcg_css = task_get_css(current, io_cgrp_id);
+#endif
+	queue_work(bpf_file_ra_wq, &ra->work);
+	return 0;
+}
+
 /**
  * bpf_timer_cancel_async - try to deactivate a timer
  * @timer:	bpf_timer to stop
@@ -5471,6 +5645,7 @@ BTF_ID_FLAGS(func, bpf_call_rcu, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_call_rcu_tasks_trace, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_dynptr_from_file)
 BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
+BTF_ID_FLAGS(func, bpf_file_readahead, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
 BTF_ID_FLAGS(func, bpf_task_real_parent, KF_RCU | KF_RCU_PROTECTED | KF_RET_NULL)
 BTF_KFUNCS_END(common_btf_ids)
@@ -5480,6 +5655,21 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
 	.set   = &common_btf_ids,
 };
 
+static int __init bpf_file_ra_init(void)
+{
+	int i;
+
+	for (i = 0; i < BPF_FILE_RA_NR; i++)
+		INIT_WORK(&bpf_file_ra_tab[i].work, bpf_file_ra_work);
+	bpf_file_ra_wq = alloc_workqueue("bpf_file_ra", WQ_UNBOUND, BPF_FILE_RA_NR);
+	if (!bpf_file_ra_wq)
+		return -ENOMEM;
+	/* A worker that waits must not keep a NUMA node's other items from running. */
+	workqueue_set_min_active(bpf_file_ra_wq, BPF_FILE_RA_NR);
+	return 0;
+}
+late_initcall(bpf_file_ra_init);
+
 static int __init kfunc_init(void)
 {
 	int ret;

