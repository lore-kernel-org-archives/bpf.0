Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340191;
	b=lbsEQyX10gSfrULiR3oJg/uXf1zMolISgjVAFC/auW1tfESCU2kUuTArXut4wFh7niCa
	 sdyIPnCjYAv1yjCB6jf2y2Jm1araNV9a6+gTxCINVQF70w06OawXgv2KzBfIsOKQpIZi+
	 NBGMpV6XVMi47nRo3jzzvWL5HvVsRITMChWcTjoMpiqqCWAq9HC7pGwj9ZVWmWkgnqp6L
	 Axaktl3QFygHoNnq8zC6M82wlY9IusrDnFNpM9+cH7tdXGl1DgLRU0p+Zo0d9FIulAEA0
	 VF8gd2KxwYpCg5bCWJVq5QBinCJbZhryEcE87d7q8PRxT8pFEBA9fbqPd1yB2v3l4bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340191;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=DWcFw4bVSezS69ZYxK9jjYuNq8b52y6G2bB94RWv9OA=;
	b=1Ft+a0uA2yyo/0Ek7jOWeWchXhmeSWehqCctn5HvJqj3aNcA4gDVdsbimBgBIdqMLHGZ
	 qxT1RxHDn3UQUuBxZs7fiDtu1jfouFVf/ixXogiX7Lm2w/F8vgzrkWn2s396nVhKSFcqr
	 f4lQa1XsRITbv3V5vKOlfQ7NSPS/bMiWj9ekaiiTESUMQyfeqGbq1GQ4hjne4/WVh7Skk
	 gBrQaZf1Hizjk0SxZZOHybndNAnx8yHdiLAUq0TQtYEdhSB+7SzIUtAf70zQCePe3y975
	 MnKX1Wd91PEsJHS8dOuOogR1OvsKNaJnMZxozXApRkB9/NdjWWr4l76US6gm/2h+aWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mYfYfxJS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0EUpUJrZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lXXk0ipp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="3Kjby7l/";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A40606A31D;
	Tue, 15 Dec 2026 13:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mYfYfxJS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0EUpUJrZ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lXXk0ipp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3Kjby7l/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6EDDF1F7A9;
	Tue, 15 Dec 2026 13:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797340188; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DWcFw4bVSezS69ZYxK9jjYuNq8b52y6G2bB94RWv9OA=;
	b=mYfYfxJSsasclPNBaPBnI02mlFmbCXRzRCJuRprC9g9jrxI1oMnOQ92NFtCxnq0vUw+hTV
	5sbUogWeihneijNArcyxhRTqkcAVeyiUdxXWbpnOydS73hScpwKYw+ommUS9XURvmq1FPa
	Ul4neE84TXzxinP6pCAU9ilwjtVQjRk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797340188;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DWcFw4bVSezS69ZYxK9jjYuNq8b52y6G2bB94RWv9OA=;
	b=0EUpUJrZAhbaW6o4L1B03Mth1aFtkKUuiH3a6YvKvhx4ZpIwnhM6KYKGLz68JEhpQhKWl5
	QJ/qgaM/qx92YRCA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797340187; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DWcFw4bVSezS69ZYxK9jjYuNq8b52y6G2bB94RWv9OA=;
	b=lXXk0ippX16x2oMY13cfobKTk/nkrVj2Y3BBqPI/wcipoRpdefu2X1uWFHKgwa2PPjvnEZ
	QqXbLkQH69FhEeYn2G3VtrioxDrK4sVXNQKYBah0bM7qnSyTFrsnaRHvJKouvz2A5iq8up
	7CyD0xmbmqYXKajXVd5IkmEt9bkKuDk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797340187;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DWcFw4bVSezS69ZYxK9jjYuNq8b52y6G2bB94RWv9OA=;
	b=3Kjby7l/ccG6a5n9rMfJIQ2F8WTmbIDVKwoa4MkaQuaj0/Ly+nbpiMSLAu353yxShuGHzQ
	I9GrOSfI/N2e3jDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 525CA1344F;
	Tue, 15 Dec 2026 13:09:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NqB4ERs8IWsdDAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 13:09:47 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EDB9D11E9C1; Tue, 15 Dec 2026 14:09:46 +0100 (CET)
Date: Tue, 15 Dec 2026 14:09:46 +0100
From: Jan Kara <jack@suse.cz>
To: Josef Bacik <josef@bacik.io>
Cc: Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Mykyta Yatsenko <yatsenko@meta.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Christoph Hellwig <hch@infradead.org>, Matthew Wilcox <willy@infradead.org>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Shuah Khan <shuah@kernel.org>, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next 1/2] bpf: add bpf_file_readahead()
Message-ID: <zx3uex3w7lguz5chrawvrm6lnffi6ozi3ctu67uevjz5eloswn@rxuxtc5xhw4t>
References: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
 <20261210-b4-bpf-file-readahead-v1-1-16e5cdd35dfd@bacik.io>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-b4-bpf-file-readahead-v1-1-16e5cdd35dfd@bacik.io>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[24];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,iogearbox.net,gmail.com,linux.dev,etsalapatis.com,meta.com,infradead.org,suse.cz,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo,plumgrid.com:url,bacik.io:email,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Fri 11-12-26 11:19:11, Josef Bacik wrote:
> If a sleepable program reads a file with bpf_dynptr_from_file(), it waits
> for the file system under rcu_read_lock_trace().  Until the read is done,
> no sleepable program gets freed and nobody can detach a kprobe.  That's
> forever if the file is on FUSE and the server doesn't answer.
> 
> A program that creates the dynptr under bpf_rcu_read_lock() only reads
> what's in the page cache, so it never waits.  But then there's no way to
> get the rest of the file into the page cache.
> 
> Add bpf_file_readahead(), which has a worker call vfs_fadvise() with
> POSIX_FADV_WILLNEED, so that the program can try again later.  The worker
> uses the credentials of the file's opener, and charges the cgroups of the
> task that the program runs in.
> 
> The worker may wait for the file system for a long time too, so there are
> only 32 work items, and one super block can't have more than 8 of them.
> If there's none left, bpf_file_readahead() returns -EBUSY.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

I didn't really review the sanity of the BPF parts of this patch but I'm
fine with exposing the functionality through BPF so feel free to add:

Acked-by: Jan Kara <jack@suse.cz>

I'd only note that e.g. because you allow only one pending BPF readahead
per inode, then if you have more programs that try to use this
functionality, they can easily step on one another's toes. I'll leave it
upto BPF folks to judge whether that's expected in BPF land or not.


								Honza

> ---
>  kernel/bpf/helpers.c | 190 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 190 insertions(+)
> 
> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index af452e82949382..5bb80a3ff82881 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  /* Copyright (c) 2011-2014 PLUMgrid, http://plumgrid.com
>   */
> +#include <linux/backing-dev.h>
>  #include <linux/bpf.h>
>  #include <linux/bpf_unwind.h>
>  #include <linux/btf.h>
> @@ -15,8 +16,10 @@
>  #include <linux/uidgid.h>
>  #include <linux/filter.h>
>  #include <net/xdp.h>
> +#include <linux/cred.h>
>  #include <linux/ctype.h>
>  #include <linux/jiffies.h>
> +#include <linux/kthread.h>
>  #include <linux/pid_namespace.h>
>  #include <linux/poison.h>
>  #include <linux/proc_ns.h>
> @@ -31,9 +34,14 @@
>  #include <linux/task_work.h>
>  #include <linux/irq_work.h>
>  #include <linux/buildid.h>
> +#include <linux/fadvise.h>
> +#include <linux/file.h>
>  #include <linux/mm.h>
>  #include <linux/mman.h>
>  #include <linux/limits.h>
> +#include <linux/memcontrol.h>
> +#include <linux/sched/mm.h>
> +#include <linux/sizes.h>
>  
>  #include "../../lib/kstrtox.h"
>  
> @@ -5182,6 +5190,172 @@ __bpf_kfunc int bpf_dynptr_file_discard(struct bpf_dynptr *dynptr)
>  	return 0;
>  }
>  
> +/*
> + * Read-ahead for bpf_file_readahead(). A worker can wait for a long time, for
> + * a lock of the file system or a FUSE server, so the work items are few and
> + * have a queue of their own. An inode takes one at a time and a superblock 8 of
> + * the 32.
> + */
> +#define BPF_FILE_RA_NR		32
> +#define BPF_FILE_RA_PER_SB	8
> +#define BPF_FILE_RA_MAX_LEN	SZ_64M
> +
> +struct bpf_file_ra {
> +	struct work_struct work;
> +	/*
> +	 * Whose work item this is, under bpf_file_ra_lock, NULL if it is free.
> +	 * The worker's last fput can free them: compare, do not dereference.
> +	 */
> +	struct inode *inode;
> +	struct super_block *sb;
> +	/* Written before the work is queued, for the worker. */
> +	struct file *file;
> +	struct mem_cgroup *memcg;
> +	struct cgroup_subsys_state *blkcg_css;
> +	loff_t offset;
> +	loff_t len;
> +};
> +
> +static struct bpf_file_ra bpf_file_ra_tab[BPF_FILE_RA_NR];
> +static DEFINE_SPINLOCK(bpf_file_ra_lock);
> +static struct workqueue_struct *bpf_file_ra_wq;
> +
> +static void bpf_file_ra_work(struct work_struct *work)
> +{
> +	struct bpf_file_ra *ra = container_of(work, struct bpf_file_ra, work);
> +	struct cgroup_subsys_state *blkcg_css = ra->blkcg_css;
> +	struct mem_cgroup *memcg = ra->memcg, *old_memcg;
> +	loff_t off = round_down(ra->offset, PAGE_SIZE);
> +	struct file *file = ra->file;
> +	const struct cred *old_cred;
> +	loff_t end, step, len;
> +
> +	/* vfs_fadvise() reads the larger of ra_pages and the device's I/O size at most. */
> +	step = (loff_t)max_t(unsigned long, file->f_ra.ra_pages,
> +			     inode_to_bdi(file->f_mapping->host)->io_pages) << PAGE_SHIFT;
> +	end = min(ra->offset + ra->len, i_size_read(file_inode(file)));
> +	if (!step)
> +		end = off;
> +
> +	/*
> +	 * A FUSE server is sent the ids of whoever asks, so ask as the file's
> +	 * opener. Charge the pages and the I/O to the cgroups of the task that
> +	 * the program ran in.
> +	 */
> +	old_cred = override_creds(file->f_cred);
> +	old_memcg = set_active_memcg(memcg);
> +	if (blkcg_css)
> +		kthread_associate_blkcg(blkcg_css);
> +	while (off < end) {
> +		len = min(end - off, step);
> +		if (vfs_fadvise(file, off, len, POSIX_FADV_WILLNEED))
> +			break;
> +		off += len;
> +		cond_resched();
> +	}
> +	if (blkcg_css)
> +		kthread_associate_blkcg(NULL);
> +	set_active_memcg(old_memcg);
> +	revert_creds(old_cred);
> +
> +	/*
> +	 * A last reference's ->release() can wait for a server. fput() would
> +	 * leave that to the one work item that runs all of the host's delayed
> +	 * fputs. Here it stays in the table: this thread holds no lock and
> +	 * nothing flushes its queue. What ->release() puts in turn still goes there.
> +	 */
> +	__fput_sync(file);
> +	mem_cgroup_put(memcg);
> +	if (blkcg_css)
> +		css_put(blkcg_css);
> +
> +	spin_lock(&bpf_file_ra_lock);
> +	ra->inode = NULL;
> +	spin_unlock(&bpf_file_ra_lock);
> +}
> +
> +/**
> + * bpf_file_readahead() - Start read-ahead of a part of a file without waiting
> + * @file: a regular file, the one whose mapping holds its pages
> + * @offset: where in the file the part starts
> + * @len: its length in bytes; only the first 64 MiB are read
> + *
> + * Has a worker ask for read-ahead the way posix_fadvise(POSIX_FADV_WILLNEED)
> + * does, and returns without waiting. A later read of a file dynptr that looks
> + * in the page cache alone can then find the pages. The worker holds a
> + * reference to @file until it has asked. The pages and the I/O are charged to
> + * the cgroups of the task that the program runs in, which for a bpf_wq
> + * callback are the root's.
> + *
> + * A vm_file is such a file. A file that was opened by name on a file system
> + * that keeps its pages in another file is not. Of those only an overlayfs file
> + * is refused. An erofs file that shares its pages, or a FUSE passthrough file,
> + * is accepted and its reads go on failing. A read-ahead that fails leaves
> + * pages that a later call does not read again. So a program should not call
> + * this for the same pages without end.
> + *
> + * Return: 0 if the read-ahead is queued, which does not promise the pages,
> + * -EALREADY if one for this inode is not done yet and this one is dropped,
> + * -EBUSY if the work items or the superblock's share of them are in use,
> + * -EBADF if @file is not open for reading, -EINVAL if it is not a regular file
> + * or is an overlayfs file, @len is 0 or @offset + @len overflows, -ENOMEM if
> + * there is no workqueue.
> + */
> +__bpf_kfunc int bpf_file_readahead(struct file *file, u64 offset, u64 len)
> +{
> +	struct inode *inode = file_inode(file);
> +	struct bpf_file_ra *ra = NULL;
> +	int i, ret = 0, sb_cnt = 0;
> +
> +	/* An lsm.s/file_open program runs before ->open(), and the worker needs an open file. */
> +	if (!(file->f_mode & FMODE_OPENED) || !(file->f_mode & FMODE_READ))
> +		return -EBADF;
> +	/* overlayfs passes the advice on to a file that the reader of @file does not look in. */
> +	if (!S_ISREG(inode->i_mode) || (file->f_path.dentry->d_flags & DCACHE_OP_REAL))
> +		return -EINVAL;
> +	if (!len || offset > LLONG_MAX || len > LLONG_MAX - offset)
> +		return -EINVAL;
> +	if (!bpf_file_ra_wq)
> +		return -ENOMEM;
> +	len = min_t(u64, len, BPF_FILE_RA_MAX_LEN);
> +
> +	spin_lock(&bpf_file_ra_lock);
> +	for (i = 0; i < BPF_FILE_RA_NR; i++) {
> +		struct bpf_file_ra *cur = &bpf_file_ra_tab[i];
> +
> +		if (!cur->inode) {
> +			ra = ra ?: cur;
> +			continue;
> +		}
> +		if (cur->inode == inode) {
> +			ret = -EALREADY;
> +			break;
> +		}
> +		if (cur->sb == inode->i_sb)
> +			sb_cnt++;
> +	}
> +	if (!ret && (!ra || sb_cnt >= BPF_FILE_RA_PER_SB))
> +		ret = -EBUSY;
> +	if (!ret) {
> +		ra->inode = inode;
> +		ra->sb = inode->i_sb;
> +	}
> +	spin_unlock(&bpf_file_ra_lock);
> +	if (ret)
> +		return ret;
> +
> +	/* The worker isn't queued yet, so it can't read these. */
> +	ra->file = get_file(file);
> +	ra->offset = offset;
> +	ra->len = len;
> +	ra->memcg = get_mem_cgroup_from_mm(current->mm);
> +#ifdef CONFIG_BLK_CGROUP
> +	ra->blkcg_css = task_get_css(current, io_cgrp_id);
> +#endif
> +	queue_work(bpf_file_ra_wq, &ra->work);
> +	return 0;
> +}
> +
>  /**
>   * bpf_timer_cancel_async - try to deactivate a timer
>   * @timer:	bpf_timer to stop
> @@ -5471,6 +5645,7 @@ BTF_ID_FLAGS(func, bpf_call_rcu, KF_IMPLICIT_ARGS)
>  BTF_ID_FLAGS(func, bpf_call_rcu_tasks_trace, KF_IMPLICIT_ARGS)
>  BTF_ID_FLAGS(func, bpf_dynptr_from_file)
>  BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
> +BTF_ID_FLAGS(func, bpf_file_readahead, KF_SLEEPABLE | KF_PERFMON)
>  BTF_ID_FLAGS(func, bpf_timer_cancel_async)
>  BTF_ID_FLAGS(func, bpf_task_real_parent, KF_RCU | KF_RCU_PROTECTED | KF_RET_NULL)
>  BTF_KFUNCS_END(common_btf_ids)
> @@ -5480,6 +5655,21 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
>  	.set   = &common_btf_ids,
>  };
>  
> +static int __init bpf_file_ra_init(void)
> +{
> +	int i;
> +
> +	for (i = 0; i < BPF_FILE_RA_NR; i++)
> +		INIT_WORK(&bpf_file_ra_tab[i].work, bpf_file_ra_work);
> +	bpf_file_ra_wq = alloc_workqueue("bpf_file_ra", WQ_UNBOUND, BPF_FILE_RA_NR);
> +	if (!bpf_file_ra_wq)
> +		return -ENOMEM;
> +	/* A worker that waits must not keep a NUMA node's other items from running. */
> +	workqueue_set_min_active(bpf_file_ra_wq, BPF_FILE_RA_NR);
> +	return 0;
> +}
> +late_initcall(bpf_file_ra_init);
> +
>  static int __init kfunc_init(void)
>  {
>  	int ret;
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
