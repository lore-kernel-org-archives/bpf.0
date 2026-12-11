Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005976;
	b=uam0Ja3bYJzcqrOoM+T9E/+LAp9bGSUR8GxIk/l/arcGKnHqhSI0V6IebZXLQI0J/ykO
	 shO6JsegnZ8cZY4ZkGfvB1EgSgwjOZqNTUBCAv+eyZLzz0IIo/4KahyyWPmhJAqq8npTi
	 BjhWxT55ge4cXwk8iLLUs3fup/jbcLydeZF5dzOoUWN+pHEl0LYsDd8gD5QUjFSdrTwZX
	 GKY43bR76TyTAmAg4u/SSGThSxyOY9K7OfyXYKEgtyw37/Ihm/AouQ9NR0taeq+1LWvzm
	 NFkp58Aec4vFKGmoNK46qfqscFoggaQuBzDdqJI0aflfCONhGwZc0+SDtUERfzsyd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005976;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MbcUBUTZNRhNjTsnx2GSdy9rDvWpI72cf8cetHlsThs=;
	b=ignDeCRyecLQ3+Zg4qfViDjyxv7i4R8Eo5zSv8SqoPNHlZgYmBOx0SrhSTiM3pPpMQW3
	 LXnrvZcrwZC4bCKA3oiFk1y6nS4C3ZoTtUaJp1IEpIFi9CNBJCMYSCQNE46GCFvGcaDhM
	 xPAn0DtfrMalz7Iz4mENrx/Ov1ecnmVcQnEr673yDONG+5flLY+PKHsjPUGRI8ZnSd9YW
	 +FMA3tY3SpIRVzI79CkYjxXnCBA371fIYr7Ac6iIk9feyZ3C7xNP1POXNjHA8j0PsVk9B
	 ZXJPSdKKjYnJUKgwTg7F5TBSyYujT/3goBkgvOZjfYz/pJTBtr493FPS7Dxrofp7y0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MyanYqWu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Kdtb7/rG";
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E80606A6A4
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E80606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MyanYqWu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kdtb7/rG
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9DE561301F97
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 11:19:35 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:19:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797005972;
	 x=1797009572; bh=MbcUBUTZNRhNjTsnx2GSdy9rDvWpI72cf8cetHlsThs=; b=
	MyanYqWuDeP/wZyThqTb2Uq27ezboNhjbBTfuUu1nguoAZb1xZMOiw4IOAYWzQy2
	f0JmX/i7I+chqTdg3ZpUjWuIDsuR8G8AWYTnGOd6G166Us6bcFJ+VFz6GS6H2gSD
	FZS00gO0ie5ouLXr7EUb2orwRTCx9MvsnYhpsxuTYA/tLEce8LssYZ6dK8VVAL+J
	ILthJ3WaOi5zB6vyl2VnpjRfEMqhDOsXHwWTbL87u9BXbps8NFMe1QVx2hgZQZm8
	l6OV25NB2RlBCdOn/d0LIX5j4pcrQeRHg2o3LKpq7v4Vr+/mVfAxENtVVlxY2TgM
	uZOHcYrYdC0rRwUFiVbnow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797005972; x=
	1797009572; bh=MbcUBUTZNRhNjTsnx2GSdy9rDvWpI72cf8cetHlsThs=; b=K
	dtb7/rG3PMev7oSA7xUvWR/VqhBllb/IR0341LlzJOjtOD9JojPqBUZHHy/SxfUd
	iLsU1/Q5/aNHxL5qK4DkKypClM3orAylQ1oG+cpJikk74oDxcp+Mq3cNdp6L+YbX
	hMp3vddxcubzvb4JS+F6hyXEGh/80xZDC15HsYln7m4x8N+5aAIt+OvAOBVrInGC
	5A5cqNYIeH6oF6mzL9vFvzywvDq1WNFPYBk4XE1wxj/ZXYu0s0Y/2YbbpKHbKrbE
	b8Sig9ORhfjIbKSbg/TfH3CfvW1pMoln+SRXWwzF5vw6wIHs/fS44T2BcaabwtOL
	bH4h2GOpWavXh/EuCGh7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005972; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MPuTc6y2WU8UM67OScT7/xBZWw0Qy+pz2XpwAdIKZoVk/Sm
	AUd0mmJ4Ag4G7ZYlrCua08CHt4pZ3rvIdefGgKcIuLrsdYMPEGL/UR8lRC+l+vtf
	gNkZnfdWj4THUu3hM5+qaOu7OJRf9lb442vh626fHBKCCO6YdXudgGFqFxLbuulV
	FoJaJOZjXqzpzXs2l0hwzsJtBzSdVT71WxB9tymHHylvdvLanQrDhPofJmGKG6ug
	I4uRIerFi76y2NbtZGtlePgGXDgGJLbEv2N34gKcOQbzBXrL4wREAluJlBsC8CH6
	aWCv+Hvum2Qp+O2tUQ6U4En9NcZ/U9ZIilw3bfw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:22AHWcn4ljm0asonupreHuBIWgJlo/oU0y0qeWn/2vk=:jPrk0/xAMdZekL/OX4gQacKRUMVsNCAqQLFuta/sOxw=;
X-ME-Sender: <xms:lCIca-z2csgYuYWCbjoMEa4ZCeBeci3ELppNEqpopgC5rR3DLzyzCA>
    <xme:lCIca1H-6cepNbyAiTNgKsHc4qBiGuzC1rc98scRw5uN4t0cs2AI_hBKThPEnvyfS
    IHm-OKK26zS2mELD61dwQwYNiruztXCfGUe2kTG_nLOOV_bSqXPdihW>
X-ME-Proxy-Cause: dmFkZTGVr3woeG5/afq27t9QvA0fd9cn+dh6lJzHNfOwzqsI6VkngPquj99vaHd+UORu2v
    fggzIqQ0Y5DS5dgDZUJ4bZfAt/wzt2WyJQDxPkAf5mU12fqu7u/Y3/fKXBoycvgK1huJzS
    zLml9NY1AnyXNxLZwYV3VZzQjqQVTX/kHrrrkcWox6UXFx6V46Bd/Qaw1X8gGlNxEjGkS/
    C4ruc5R+B9UCSGNeiYjJVK9PenaDyrVzO5LVtWmDsoU2BT6f5RuhJJu0N9UTrawPe5CEiv
    hl9Wth9Y2FDqpyuD/Z/IHNTjS81+2+Wd1wAofysh/IFcPMrvuF7kyS9yYTdP4gxK6cHhoQ
    gy02YaRga1APYW3x+/cOjT48TlS7Jf8vE3K9A/K1aPLFAt1IkA3rvCxTQoed2y9K2U8Krz
    3dISFAKk7qfyvIDmPPK2DadArdVB+mk7zEtVviK26Y7zPF3HI6RabH3RasW7Iv7w0UlOaG
    WgpIWo6H9NVv/6FBTg7qxEvTTdgvaZm5Ouhn8IzDLoGznzM/0RwTFhgxhIJwgSkw9oycvv
    V/TDpA9BpgkGICQIz4cujs5j8JTLt0Ph90/xeYzn9FH0WAK12P77z4KImvNlBENMyO9Lbb
    3jQ/iP5mg7M4gS47zLSdrxKoCnlCDyTgBxrlzDiOk9Ltvac22hP6sqbDEJHA
X-ME-Proxy: <xmx:lCIca4y2dDv3I_aNMHZoPJYEUOCEzqHcQnKyyU5rIm9AXvWkZTppAg>
    <xmx:lCIcaxJ1FOD_C-Fuc8TAcy4f271wW5WEZbB1qczOS7II1h54arelFw>
    <xmx:lCIca34VqKq6QqEn03iO_pzRnwzkmP9ggK3fG7Ps0TioN6dePSPz4w>
    <xmx:lCIca4kqq820ruY77mm5r_Qih0MqUqi01H-JVKlK9gJPc2oD4edPKQ>
    <xmx:lCIca_UTXgTDvj_DnFBJykN1v6izXHWUM0H_SDxGH6A3UoynL-4R4MNl>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 22A7FB60070; Fri, 11 Dec 2026 11:19:32 -0500 (EST)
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
Date: Fri, 11 Dec 2026 11:19:11 -0500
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
Message-Id: <20261210-b4-bpf-file-readahead-v1-1-16e5cdd35dfd@bacik.io>
In-Reply-To: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
References: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
Subject: [PATCH bpf-next 1/2] bpf: add bpf_file_readahead()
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
index af452e82949382..5bb80a3ff82881 100644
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

